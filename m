Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450808;
	b=Mh81X7v2wdR8srECBd+1+7I+8boUmtZEh0qcNUzNAvUoLBGyOKsLg0G7Fu35P5J4WK7Y
	 9CUQf3LBa7yjjnOCUo2lIlY1JhAcQb+Uk+XMGo5bn76LH2mjeuhVutFcHDXD0/qMgJxPS
	 W+kY6ZdLpROXP8lchQX0QdxCBwGwryBJWQ3kzPCfwSqS5KgbHCKh6yyHAYHzl33W/rH0B
	 itfZAGNGBqhXjkY87WTDphHdH7PpkaaqnSl3TG7hw4MeQsmNev+zTkGkYQ6xz+CFCNR0L
	 06pI3fSVL4GpvHl7AYtGLu4pNhtK0D0hFB05+nc7++MJW9dDBFSt9eOwFtc52ClK75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ZWP4bNbiuAjZOAn1I4aV4yhOJgtnoKQAHvBDTUhLO5k=;
	b=LEZ67CY60adNk8XVaGF2n/bmfEHfsYRdlYb/7MtI2xmYalWMvtqobcJqA82afQNMQZ+e
	 LVL8UK8QNS36MJKwQDdibQRHx4TMQD9P/lHE8c14mgjQ1QRsAEDVuwd4Wnd6zK2qEHyFt
	 AG4ctGz0laubMzb578oOURSuBaryLS8F6hxpd/vyyLltnSGiumyGd0aTuAoWdONb/uYjX
	 tKWNISnZz7PHb45UiiwOprQAiRcMbVqQRx22hIc/M47b51HRMUwKBzomVJ7u/TrQqRC97
	 25rHgNuLuLl31EdjFepR8RXA6dIRfJy3q4txYeOEe7xhGpfIf/RZIBkxoDfWCqh/LzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9foENFl;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCF6606A682
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCF6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9foENFl
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-46556b9e02cso4165783fac.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450807; x=1799055607; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZWP4bNbiuAjZOAn1I4aV4yhOJgtnoKQAHvBDTUhLO5k=;
        b=S9foENFl5URgjMKB3kbKtjzrRP1TIADn39/doKY7cS2+PXUi4qkHsaTdwJ0WPn8k/N
         0Kh9IiF/3FI3/Tx7a1obqPIQA3OyqJeeAdE3HKJxik6h3Vc++vTnHIxOSOsRc2xIvF6K
         Ek/4AFDqYqdDh90Bmma9+pJUoRnFtll/2Xo3RJ09LTLkJL9iMRX7TJtDPe4ZDcKj+GAh
         ldWDUQQOGii0Le3C2SYmcIbQS98xJlTdIy07fy6XomAXJ3ocU1RMDnd1E3fDn78FeKA/
         H1ivVY8rDPaLiK4fAFhqqacREonTwk47yfaJtVh+snM7ZSb4Wmxgwkp+/tBuq6qAX4g5
         Z77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450807; x=1799055607;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZWP4bNbiuAjZOAn1I4aV4yhOJgtnoKQAHvBDTUhLO5k=;
        b=PNSIqbb3XtncDzlDzkHUwwTAZVxceEpmkj5IbaPvBMYTWiiakjWbUnZTT0EMC3TtdI
         M/OomlTcSQZwFxDnCko/Sr09FbgThgqro6tp8grV2SO9n5IMegMRbQlWqSyjYwpeR9SB
         bOE/obduI5CWaM06K95u/0LY7ItZwwHH8aBRPvgyi5azb4Piiv6/VRhcrpXhisC9f/vc
         txGOETSU1qIzmrZFqTVKTHdjEwrapgdS0fNpO/togRxWPaY0zehuBtTH8HO5T8+kWx+j
         CGnV58+2w4PhWE+m+GkIpqxGpbSC1P6qXSskdeXYFxaOZBZVQns89R60/wP9AmYI4pBU
         MiOA==
X-Gm-Message-State: AB4q+uFzD5V+bjzFuj0Ps2T9IpnpjRRpQwnNhn6S16saVQUgme605ioy
	+h70spVlbgfG++QYG/zCqlK49BY8bawTqkihLLL9zp7yMzEWM5JM1T4bdNs9Mw==
X-Gm-Gg: AZFdTZcHHsuPsGdftBruKi3l13vBOzq3/UyZed4jTMseqGyuCMZwAy4NPpK9gF6wpit
	4lWyZyXj8Uh2AgeJei4cXk++NmDY+KIztShWt4cn590mX8t69YdQwEhOyFutH8BkmR5milWS8gu
	zXwdtHpw5BzTOBXrAsgOb+AUgy4kEh+bOf43MqWNlZ3wy/JsMtrvXbn3jQ34KRIbsFOblXDSUf9
	PvLjrD0mLpdUdEcIlQbfFTF78f349udiTGuEWWIkK3DEIUGNI1heB5bC2IoKVBMQfftTY+k3Ro8
	j6EKK2iXXMyvhjQXQvmgOqLmoH5DYN21YsLFmjgdznp6SyEJPFGQMxqnwBa743CNpyCak9rTriE
	P7kEqdEFl4brrNBbeyIcO50Nm3rZljDslN3Y5qkjMsET5RPTlCLOWCDg2t6UlwXP75I+h8WXhCi
	cS4AQjTkI2sQAoe0vIvhtpcKZrM9Vp5T6ZO4fvZY+PryvBhR2luw2BNwTyvVeQBsoaZB17SLNoD
	18El2qPxE1TA33eh4PcFYnD2Tv1vTYbWCUPwoqr/XkuLVlTUP1L1eDTBV1fg3KqV8VyvNJ4+hlp
	PL7dSUsMokvXcI9lcj4dfCOzwXK1BF8=
X-Received: by 2002:a05:6870:a414:b0:4ae:2a8c:e9b9 with SMTP id 586e51a60fabf-519824a21cemr13721869fac.26.1798450806881;
        Mon, 28 Dec 2026 01:40:06 -0800 (PST)
Received: from [172.17.0.2] ([52.242.242.184])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5159a1fa9aasm19777964fac.12.2026.12.28.01.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:40:06 -0800 (PST)
Message-ID: <6b322e76.dba21f9a.75325.4a84@mx.google.com>
Date: Mon, 28 Dec 2026 01:40:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5407567654663216280=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, tokosm4@gmail.com
Subject: RE: Bluetooth: hci_event: Prevent premature disconnect during legacy pairing
In-Reply-To: <20261228022407.321896-1-tokosm4@gmail.com>
References: <20261228022407.321896-1-tokosm4@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5407567654663216280==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254991/

---Test result---

Test Summary:
CheckPatch                    PASS      0.71 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.30 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      31.81 seconds
CheckAllWarning               PASS      35.66 seconds
CheckSparse                   WARNING   39.20 seconds
BuildKernel32                 PASS      31.84 seconds
CheckKernelLLVM               PASS      34.93 seconds
TestRunnerSetup               PASS      759.16 seconds
TestRunner_l2cap-tester       PASS      15.29 seconds
TestRunner_iso-tester         PASS      17.29 seconds
TestRunner_bnep-tester        PASS      3.17 seconds
TestRunner_mgmt-tester        PASS      88.89 seconds
TestRunner_rfcomm-tester      PASS      4.52 seconds
TestRunner_sco-tester         PASS      5.62 seconds
TestRunner_ioctl-tester       PASS      4.65 seconds
TestRunner_mesh-tester        PASS      4.52 seconds
TestRunner_smp-tester         PASS      4.38 seconds
TestRunner_userchan-tester    PASS      3.24 seconds
TestRunner_6lowpan-tester     PASS      4.43 seconds
IncrementalBuild              PASS      29.23 seconds

Details
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1459

---
Regards,
Linux Bluetooth


--===============5407567654663216280==--
