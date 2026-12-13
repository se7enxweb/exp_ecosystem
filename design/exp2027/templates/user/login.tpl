<section class="py-5">
    <div class="row justify-content-center px-3">
        <div class="col-12 col-md-6 col-xl-4 card border-0 shadow">
            <div class="card-body py-4">
                <form method="post" action={"/user/login/"|ezurl} name="loginform">
                    <h1 class="h3">{"Login"|i18n("design/ezwebin/user/login")}</h1>
                    <p class="text-muted mb-4">
                        {"Please enter your username and password to login."|i18n("design/ezwebin/user/login")}
                    </p>

                    {if $User:warning.bad_login}
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <h4>{"Could not login"|i18n("design/ezwebin/user/login")}</h4>
                            <p>
                                {"A valid username and password is required to login."|i18n("design/ezwebin/user/login")}
                            </p>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    {else}
                    {* if $site_access.allowed|not}
                        <div class="alert alert-warning alert-dismissible fade show" role="alert">
                            <h4>{"Access not allowed"|i18n("design/ezwebin/user/login")}</h4>
                            <p>{"You are not allowed to access %1."|i18n("design/ezwebin/user/login",,array($site_access.name))}</p>
                            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                        </div>
                    {/if *}
                    {/if}
                    <div class="row g-3">
                        <div class="col-12">
                            <label for="username"
                                class="form-label">{"Username"|i18n("design/ezwebin/user/login",'User name')}</label>
                            <div class="labelbreak"></div>
                            <input class="form-control" type="text" name="Login" id="username"
                                value="{$User:login|wash}" />
                        </div>

                        <div class="col-12">
                            <label for="password"
                                class="form-label">{"Password"|i18n("design/ezwebin/user/login")}</label>
                            <div class="labelbreak"></div>
                            <input class="form-control" type="password" size="10" name="Password" id="password" />
                        </div>
                        {*if ezini( 'SiteSettings', 'AdditionalLoginFormActionURL' )}
                            <div class="col-12 text-end">
                                    <a href="{ezini( 'SiteSettings', 'AdditionalLoginFormActionURL' )}">{"Log in to the eZ Publish Administration Interface"|i18n("design/ezwebin/user/login")}</a>
                            </div>
                        {/if*}
                        {if ezini( 'Session', 'RememberMeTimeout' )}
                            <div class="col-12">
                                <div class="form-check">
                                    <input class="form-check-input" type="checkbox" id="cookie" name="Cookie" />
                                    <label class="form-check-label" for="cookie">
                                        {"Remember me"|i18n("design/ezwebin/user/login")}
                                    </label>
                                </div>
                            </div>
                        {/if}
                        <div class="col-12">
                            <input class="btn btn-gradient rounded-pill" type="submit" name="LoginButton"
                                value="{'Login'|i18n('design/ezwebin/user/login','Button')}" />
                            {* if ezmodule( 'user/register' ) *}
                            {*    <input class="btn btn-outline-primary" type="submit" name="RegisterButton" id="RegisterButton" value="{'Sign up'|i18n('design/ezwebin/user/login','Button')}" /> *}
                            {* /if *}
                        </div>
                        {if ezini( 'SiteSettings', 'LoginPage' )|eq( 'custom' )}
                            <div class="col-12 text-end">
                                <a href={'/user/forgotpassword'|ezurl}>
                                    {'Forgot your password?'|i18n( 'design/ezwebin/user/login' )}
                                </a>
                            </div>
                        {/if}
                        <input type="hidden" name="RedirectURI" value="{* $User:redirect_uri|wash *}https://exponential.earth" />
                        {if and( is_set( $User:post_data ), is_array( $User:post_data ) )}
                            {foreach $User:post_data as $key => $postData}
                                <input name="Last_{$key|wash}" value="{$postData|wash}" type="hidden" />
                            {/foreach}
                        {/if}
                    </div>
                </form>
            </div>
        </div>
    </div>
</section>