Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435445;
	b=pJiKJBRSWKE3jmkVIQE3irAvrRnhJ7yXg4sx9yDf+IgBKHk0+NQm7N+QzuKpOGQxknPk
	 P1g6/DmKcZOFHDMC6ydXL4yhmrwFbzBoWwlM3maEwzED7PH7D8r1bdGyTeK5RPG3yVuf/
	 g6tb9xxS8AtRoKUopAD+railb0WKAWSbvq1t3qh+8RnsEBlOvJptoGk/aIci42VN8aXOL
	 s5z/jWfewd+9qFSXwE75w4GqtWFf8D/IUWfMVgBU4zIXepOaP6pd/UEAHwLwnpcsNq+Gm
	 Ivm2bERMMakafPUpLyUouMo7GbqMz6RTMH7HXPD29jN0+K4lcgjmO3RH1aFbX1Bw7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=a9XNLWEqbiPMagxpKBSvpJXBIPhOA5S5eSKr3TZZKNg=;
	b=kCUGL7j/DGYumw1P97Jh7B2BCyd0ATBFnttgLyBeTO7r28jecduQqJGG5HwV+YS5AAAq
	 K/ELM7WoU9d8Q+A4LKP5jTAPLlXiOlepDaF0iLdjRHZdVmBqwICKp6r/BX2sDHdcDGcM5
	 f/V7huQkMagGx+lWsm1BTUPC0C1JLkNQzaZjsxQ5m1ADKJPaHiZwy28XT8tUbzuo05lWW
	 /Cy0ZdVISOwoMCRSBdgiw4PQm2h7jV+Frr53bjCTPl0sLCGOg5tlbv4xRY7KXCgOse/te
	 xgtvrhKoy2kR28VzRVGXoJ+FKaclP1WGH46cNiOYrCaNRJRR+ICXoLT5EP/Bxl2N9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVvEqELw;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412D8606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xVvEqELw
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1322514a91.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435444; x=1798040244; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a9XNLWEqbiPMagxpKBSvpJXBIPhOA5S5eSKr3TZZKNg=;
        b=xVvEqELwNWog/JUga+ZGVrcdpUKuCS6K625BkJzA78QHFBuV6YHHEux/KvC5FVd0GP
         ZcNJn7XJ1VKdwvK1Zyye52nPX5Ja/+nUEmnCiqu3ZLYGY289UA9zk98WbQQPFST+Gk+6
         u0kV/xr50kS1Zo/pCCNuFztb/xGl5WUjyyfw16EEtr9j31GVXZRpq/FIsXIOVWMLRRVl
         DY3vADBll0y0d105+MwClV8RrsAXFdLqZbsJcN9TR2b1JjvlhPLjyFklgEjo78qL+MLV
         jfI9kjmAA/duWlcSFztY1WWeS+vu+cpSZabOhKrm/J1XX4hqxGDTcVpClvc2U1QillLe
         tARw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435444; x=1798040244;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a9XNLWEqbiPMagxpKBSvpJXBIPhOA5S5eSKr3TZZKNg=;
        b=dZSJPl5GxKMaXKiuI0q+zXWsAnq063sqBu6O2CLrprKbOtWWPQQx8jq9tjvTuNtg4n
         OvgsNTlkcYXhdNPriEF/auDXvxKgoxRCFS86t46d1HhkRSlGq4O89E/7jLtsa/Z5iyWh
         Sdc9rAvYL2xSYLD7zqfDVicJpLYgcX5ZSidf81+0u623lpho4shQpQPnqYH7SxfDDmcb
         q9Lp1pUaG3PDhw4KtEv83OIIprwzojnjMO7RKZECQl33VRJPZcGeQ7+82gAg/2NdwAZv
         VUabHipTJR7hdjLr/ZYwZJ7DHaZzjU0RtD0VQE+xxol9t1a47S2OSMZwmHaQqBmdGado
         MAnw==
X-Gm-Message-State: AB4q+uHW3vItht2mV2uADTLYi+4C8vJuwdnl2aoDD7FocQHBz1LSsv5k
	hHOkG0t8X54Ho0dolRe6+ZYlf4BLLF6n4K1avgod04y0gcEId6Wmqli/jrVv2w==
X-Gm-Gg: AZFdTZcAOrM5pw6ZlohEHG52H+Z3KGHPgl/jmFHNLpInvD4RDeASuv1HOgBhpSJbX70
	RSlIN54Mk/1n96AZZGsPbG+D0u/MFf4mVMbSvUUcwXHcy1V6HYLWZfeRWWDpmOL66LTqxqgTVu0
	tWPnpqevFC9BxKx/JdXeLwdaMUGP2qrGNjqAKc1Jr/wqcrAa3o3Inl+/jYiMHkrmujNCthg9sby
	2KZeBda/o5009bl8fnb8kNYfhXQdTuqHat5FJiJEOuz+njMUgGg746mk8W+O0GqwEk0fsX5jJf+
	4VyE77zrFwa+1MXskHw4M7CAeXP9X7oT38y4YPVdWrl52yteLvlCOVBTJExRRcX6qD/RXL/vHQo
	99OMaGkciVZhzqB4UN3ew1VKcSpFjT2mkSUEV+2J18ciqbE+v9wToP+PrwfB68eavwGr8hX1bI+
	vVSS47jsQvrOmrB/JFP+BcO7gaiwIikIyRWpVuf4ZoBGCKd9C1Wsb1CfGEVzeaUN79TcWY4FPMF
	g74aoYKUrfSXhgsjSQWz/OzJAIg5KO4iI8V2qN2TrEmExZhZXL8hjpUjCGYcUGLFDNVvmLnMhDj
	0u3ntssS
X-Received: by 2002:a17:90b:254d:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b946043358mr3023551a91.29.1797435444433;
        Wed, 16 Dec 2026 07:37:24 -0800 (PST)
Received: from [172.17.0.2] ([20.99.246.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd5csm11003855a91.8.2026.12.16.07.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:37:24 -0800 (PST)
Message-ID: <6b22b034.c234539b.22b46e.cc63@mx.google.com>
Date: Wed, 16 Dec 2026 07:37:24 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2087284610825334811=="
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
To: linux-bluetooth@vger.kernel.org, dfrancio@gmail.com
Subject: RE: Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
In-Reply-To: <20261216103857.52989-2-dfrancio@gmail.com>
References: <20261216103857.52989-2-dfrancio@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2087284610825334811==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245270/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.11 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.36 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      25.17 seconds
CheckAllWarning               PASS      29.39 seconds
CheckSparse                   PASS      30.51 seconds
BuildKernel32                 PASS      26.42 seconds
CheckKernelLLVM               PASS      25.16 seconds
TestRunnerSetup               PASS      580.84 seconds
TestRunner_l2cap-tester       PASS      15.98 seconds
TestRunner_iso-tester         PASS      11.69 seconds
TestRunner_bnep-tester        PASS      2.89 seconds
TestRunner_mgmt-tester        PASS      85.07 seconds
TestRunner_rfcomm-tester      PASS      4.10 seconds
TestRunner_sco-tester         PASS      5.26 seconds
TestRunner_ioctl-tester       PASS      4.22 seconds
TestRunner_mesh-tester        PASS      4.29 seconds
TestRunner_smp-tester         PASS      3.99 seconds
TestRunner_userchan-tester    PASS      2.96 seconds
TestRunner_6lowpan-tester     PASS      4.04 seconds
IncrementalBuild              PASS      25.39 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2,1/2] Bluetooth: Add HCI_QUIRK_BROKEN_LL_PRIVACY
WARNING: The commit message has 'stable@', perhaps it also needs a 'Fixes:' tag?

total: 0 errors, 1 warnings, 23 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15096961.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1390

---
Regards,
Linux Bluetooth


--===============2087284610825334811==--
