#include <stack>
#include <queue>
int Compare_stack_queue(std::stack<int> *s, std::queue<int> *q);
int Compare_stack_queue(std::stack<int> *s, std::queue<int> *q) {
    int result;
    std::stack<int> tmpstack;  //将队列化为栈，用栈模拟比较
        if(q!=NULL){
            int front=q->front();
             q->pop();
             tmpstack.push(front);
             Compare_stack_queue(s,q);
              q->push(front);
              return 0;
        }//倒序
    if(s->empty()&&tmpstack.empty()){
        return 1;
    }
    if(s->empty()!=tmpstack.empty()){
        return 0;
    }
    if(!s->empty()&&!tmpstack.empty()){
        int s_top=s->top();
        int tmp_top=tmpstack.top();
        if(s_top!=tmp_top){
            return 0;
        }
        s->pop();
        tmpstack.pop();
        result=Compare_stack_queue(s,q);
        s->push(s_top);
    }
    return result;
}