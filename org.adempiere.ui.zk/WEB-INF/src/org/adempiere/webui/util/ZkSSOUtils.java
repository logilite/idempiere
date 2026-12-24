package org.adempiere.webui.util;

import javax.servlet.http.HttpSession;

import org.adempiere.base.sso.ISSOPrincipalService;
import org.adempiere.base.sso.SSOUtils;
import org.zkoss.zk.ui.Session;
import org.compiere.util.Env;
import org.compiere.util.Msg;
import org.zkoss.lang.Strings;
import org.zkoss.zk.au.out.AuScript;
import org.zkoss.zk.ui.util.Clients;

public class ZkSSOUtils
{
	/**
	 * Get the atomically bound SSO session token from a ZK session.
	 * @param session ZK session
	 * @return {@link SSOUtils.SSOSessionToken} or null
	 */
	public static SSOUtils.SSOSessionToken getSSOSessionToken(Session session)
	{
		if (session != null && session.getNativeSession() instanceof HttpSession httpSession)
			return SSOUtils.getSSOSessionToken(httpSession);
		return null;
	}

	/**
	 * Clear SSO token and authenticated provider binding from a ZK session.
	 * @param session ZK session
	 */
	public static void clearSSOSessionToken(Session session)
	{
		if (session != null)
		{
			if (session.getNativeSession() instanceof HttpSession httpSession)
			{
				SSOUtils.clearSSOSessionToken(httpSession);
			}
			else
			{
				session.removeAttribute(ISSOPrincipalService.SSO_PRINCIPAL_SESSION_TOKEN);
				session.removeAttribute(ISSOPrincipalService.SSO_AUTHENTICATED_PROVIDER);
			}
		}
	}

	/**
	 * Update the error message in error.zul
	 * 
	 * @param errorMsg
	 */
	public static void setErrorMessageText(String errorMsg)
	{
		String continueMsg = Msg.getMsg(Env.getCtx(), "continue").trim();
		errorMsg =  Msg.getMsg(Env.getCtx(), errorMsg).trim();
		errorMsg = Strings.escape(errorMsg, "\"");
		String errorScript = "adempiere.set(\"zkErrorMsg\", \"" + errorMsg + "\");";
		errorScript += " adempiere.set(\"zkContinueText\", \"" + continueMsg + "\");";
		final String scr = errorScript;
		Clients.response("ssoErrorScript", new AuScript(null, scr));
	}
}
