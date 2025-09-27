<%@ page import="com.tech.blog.entties.Post" %>
<%@ page import="java.util.List" %>
<%@ page import="com.tech.blog.helper.ConnectionProvider" %>
<%@ page import="com.tech.blog.dao.PostDao" %>

<div class="row">
    <%
        Thread.sleep(1000);
        PostDao d = new PostDao(ConnectionProvider.getConnection());
        int cid=Integer.parseInt(request.getParameter("cid"));
        List<Post> posts=null;
            
         if(cid==0){
         posts = d.getAllPost();
     
        } 
        else{
        posts = d.getPostByCatId(cid);
        }
        if (posts.size() == 0) {
    %>
    <h3 class='display-3 text-center'>No post in this category</h3>
    <%
            return;
        }
        for (Post p : posts) {
    %>
    <div class="col-md-6 mt-2">
        <% System.out.println("Image file: " + p.getPpic()); %>

        <div class="card">
            <%
        String image = p.getPpic();
        if (image == null || image.trim().equals("")) {
            image = "default.png";  // agar image nahi hai to default use karo
        }
            %>


            <img class="card-img-top img-fluid" src="blog_pics/<%= image %>" alt="card img cap"
                 style="max-height: 250px; object-fit: cover;">
            <div class="card-body">
                <b><%= p.getPtitle() %></b>
                <p><%= p.getPcontent() %>   </p>
                <pre><%= p.getPcod()%>   </pre>


            </div>
            <div class="card-footer primary-background text-center">
                <a href="#!" class="btn btn-outline-light btn-sm"><i class="fa fa-thumbs-o-up"></i> <span> 10</span> </a>
                <a href="show_blog_page.jsp?post_id=<%=p.getPid()%>" class="btn btn-outline-light btn-sm">Read more..</a>
                <a href="#!" class="btn btn-outline-light btn-sm"><i class="fa fa-commenting-o"></i><span>20</span></a>

            </div>

        </div>
    </div>
    <%
        }
    %>
</div>
