package com.school.filter;

import com.school.entity.User;

import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

public class LoginFilter implements Filter {

    private String[] excludeUrls;

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        excludeUrls = new String[]{
                "/login",
                "/doLogin",
                "/logout",
                "/static/",
                "/css/",
                "/js/",
                "/images/"
        };
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession();
        
        String requestUri = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        if (contextPath != null && !contextPath.isEmpty()) {
            requestUri = requestUri.substring(contextPath.length());
        }
        
        if (requestUri.equals("/") || requestUri.isEmpty()) {
            requestUri = "/login";
        }
        
        boolean isExclude = false;
        for (String excludeUrl : excludeUrls) {
            if (requestUri.startsWith(excludeUrl)) {
                isExclude = true;
                break;
            }
        }
        
        if (isExclude) {
            chain.doFilter(request, response);
            return;
        }
        
        User loginUser = (User) session.getAttribute("loginUser");
        
        if (loginUser == null) {
            String loginUrl = contextPath + "/login";
            httpResponse.sendRedirect(loginUrl);
            return;
        }
        
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        excludeUrls = null;
    }
}
