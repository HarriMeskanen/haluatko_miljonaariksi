#include "question.h"

Question::Question(std::vector<std::string> &v)
    : locked(false)
{
    if ( !(std::istringstream(v.front()) >> level_) )
        throw -1;

    if ( !(std::istringstream(v.back()) >> correct_) )
        throw -1;

    if( ((level_ | correct_) > 3) | ((level_ | correct_) < 0))
        throw -1;

    question_ = QString::fromUtf8(v.at(1).c_str());
    choice_[0] = QString::fromUtf8(v.at(2).c_str());
    choice_[1] = QString::fromUtf8(v.at(3).c_str());
    choice_[2] = QString::fromUtf8(v.at(4).c_str());
    choice_[3] = QString::fromUtf8(v.at(5).c_str());
}
