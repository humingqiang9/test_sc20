% 定义父母关系
% 格式: parent(Parent, Child)
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系
% 如果X是Y的父母，Y是Z的父母，则X是Z的祖父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（更一般的情况）
% X是Y的祖先如果X是Y的直接父母
ancestor(X, Y) :- parent(X, Y).
% X是Y的祖先如果X是Z的父母，且Z是Y的祖先
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).