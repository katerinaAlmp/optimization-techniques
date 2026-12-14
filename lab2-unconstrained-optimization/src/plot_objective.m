syms x y;
f(x,y)=(x^3)*exp(-x^2-y^4); %γινεται και με symbolic
%f = @(x,y)(x.^3).*(exp(-x.^2-y.^4));

%[X, Y] = meshgrid(-3:0.05:3, -3:0.05:3);
%F = double(f(X, Y));

z{1}=[0; 0];
z{2}=[-1; -1];
z{3}=[1; 1];

figure(1);
fsurf(f);
%legu1=legend('f(x,y)');
%set(legu1,'FontSize',22);
%contour(X, Y, F, 20);
xlabel('x','FontSize',18);
ylabel('y','FontSize',18);
zlabel('z','FontSize',22);
title('τελική σύγκλιση του f(xk,yk) με (x0,y0)=(1,1), armijo', 'FontSize',12); %και τελικα σημεια "μεθοδος"
hold on;



%for i=1:3
    %[point] = C(:,3); %θα γραφω καθε φορα αυτο που θελω 
    %z1 = f(point(1), point(2));
    %plot3(point(1), point(2), z1, 'r-o', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
%end

