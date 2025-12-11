# ID 系统监控体系

> 所谓弯道快才是真的快，开源的目的是让大家知道代码怎么样，但是我精力真的十分有限，无法给大家提供部署服务，请谅解

最简单的部署方式：
1. 购买腾讯云轻量主机安装好docker系统
2. 看 config/deploy.yml 进行对应的修改
3. 然后看https://kamal-deploy.org/安装好kamal
4. `kamal deploy`就可以部署了
5. 可以看看我再论坛发的kamal帖子说明
6. 安装完需要用`kamal console`进入后台使用以下命令创建用户

```ruby
user = User.new
u.email_address = "你的邮箱"
u.password = "你的密码"
u.save

# 修改密码怎么办
u = User.find_by email_address: "你的邮箱"
u.password = "你的密码"
u.save
```

相关资源：
- [安卓App的配套地址](https://github.com/quant-on-quest/initial_d_android)