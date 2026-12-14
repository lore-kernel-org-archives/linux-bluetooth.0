Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248074;
	b=klJ6dBKRViU+TYmdJYvvdiWO39fG4NtW5MjVqY1CT8t/rRYzgfjbLSpX1mksI1x2LMvc
	 dY8dhUDzhJMg7zG4RH3F3gi1FIWQUCpOxfJzRO2/TNTnVuX3jP1hu1YawDRAlGDRrlmOG
	 6sJxUfxoGv1kHTwVsvCclLAAnccL4Vn4HyLSWX7QPYqHSA+DdJGEUuyPddAzIifh+D3MJ
	 aokSTQIrjBApGcyhPc8+I0gkQVJj1wszXSaWOLDqgqBWxd5rPnULzmtJoYJB/q8X89jnD
	 y6KJyC8sUU9UUpQfAWZ74d/Ld0T6JBjmyFZJs4NEBrqSqTyxHq0i2mPIQE30sy/pWww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=39IHeGRE61Km3X4Bk6xCgXJp1SFpnt180DkB7ftQbJg=;
	b=BvWG9Riv/urplXh9vsh3XWyDBO4pI+bFnta4DTpQ9fsd/Q2UXvKCM+96T4DKj5ASZM4E
	 AAAHUdrwWKeKwl4I4Cms/me6Vhb2gg5K2PYLDL4ee/TjaUnKBZpuhCVYQPXzG/fZDKHZh
	 /ThVja0bkQ2EAD3Ge+1fTdIjKQimT2GLJETsX3F2nT7kOi7ZtY1iVZdwmq+QS7ldM9mIi
	 aUvHhn7YLdtLO07v2EVEf+tBCU/bxdC/MwbRKV7W1iZA65AckKufGAAwgUpozsjpZHNsE
	 c3mVdFLScJs6OovSv8MERloohv3jWncmMrNV9ZeNIptV/NEq8rPvRjj2y4IT9BaBiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYNAEFGd;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 787FD606A697
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 787FD606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYNAEFGd
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-53644ab1f7bso26043831cf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 03:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248073; x=1797852873; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=39IHeGRE61Km3X4Bk6xCgXJp1SFpnt180DkB7ftQbJg=;
        b=XYNAEFGdM67NPbVg/pQWXScnhnHfPYspsN3SKkWwyYdJFBhMb1h2iN3s42tP4YLS/l
         SMdjAr2oELlAeHK7AVhE35W87XSrke/Xg1+dmwoJFgtLzLNH+M3C70HEy9ZF2did2fCq
         vKGZBa7vzOFwTPludF5rtagJIK90tp/lX0aTis9Kdva/o6zA1Big1l6UQXjxuuQzNIgM
         Oz/6cS1noXOwmTM+0N6t7fvCyuZIEf1UvZTFicD5+5uEKNWySOs0UiAX4qfx7r2uTQgv
         QaTcW8TUGnCTQs2ZmWkMbyxtguepyPINnHm3c3BZ3wOpRl2oxEBK/OP/HiN1YYg6NL6L
         BXKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248073; x=1797852873;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=39IHeGRE61Km3X4Bk6xCgXJp1SFpnt180DkB7ftQbJg=;
        b=nftrXX+htVoumddZCsXhK0KW+kmXmFm0ka5I2WtBV6wWdNjZyzmZa4Lvv0mCfaic13
         jrKqIW7W/2VRcabWkAubosRzzO3vcuJ0/yU7iZjxhMtJITdVN1l1m3Q7ss2K3kTQBOKF
         slFwSh0XDPj3c0TAgeqkLavTtCTfoL8HMrsGcAALWyaVxbXUPqVi+C/d82zypqYh7HiY
         C6K+Eag8VH3XP2ForRnZVTZvUey46FMeTl4YS7iEa4hM4ZFpmWQ9Q9bKUmY0AwReSlP/
         Ns3GQiL7m2RVbmhMPaCiJIputqBZLQyartQyJZ0iybnRNVdI+T2fDhKVGqlBKHSZJ1WP
         w8FA==
X-Gm-Message-State: APuU4Z9fdEhcvjICuddr2TBVwEUi8gQ2zxsE6td1tFPFZCZPlaU3YSa3
	HQemFZ02l4GrSVrtH9paCMAJRJWQtcdoW5zqm6nxINwYaQDJYR3eyzFJowSEFOwG
X-Gm-Gg: AZFdTZf2QTJQ+I/aEzSXoy2H7M+9BhxmwDDpXeEp2bJZiyp3LjCz91n6/HPXp4NH3FD
	c++asYyGlF1VD+ORgfX4nFDXZrIdjICw9Kk7TdsMVo5LefD68W3CoiESnJUwO3z412JZ7Yd/JXl
	fI5TDJiWSTW+1o0j281gpDGr8kGqZoMEGsDtqH9HxvhNFQYiF42ZhhLUZ8fJBRqzbHSnYxiaDJT
	Mf28/VlYu5x/5AqWL42GGqi+ybOSAgsV81AvunZAxSR15uozqhk9PJTlH/rFySTDNoiJzZdSNgX
	/OgDdvMBZoFtbPSGzadw7M6gLB0VichSV5bqhOFRNwez+63Y8w4T3esk8OHYSr4Hrsf6uxbXNhy
	NDSCwAGTH31YlJBRwMD+yUybnzAJsT8asdmGuxdVF7m3UudC0PzJUoMgL3VURDLnHexWTMFVgY0
	LHrfGbvTYv818nySWLAwsff1EBMne9gEjE82VyTnq97P2Mems7ixagdHmg+kPy3ocUGQ0PmLpTw
	6Zo6agZ8oIgAjm8dLKU6b1nr6krgFHldkBKMt1Ww9QTsz4U670up1CSA10sPxRx
X-Received: by 2002:a05:622a:1210:b0:55d:33e0:ac12 with SMTP id d75a77b69052e-55ea9dc7915mr127218291cf.27.1797248073250;
        Mon, 14 Dec 2026 03:34:33 -0800 (PST)
Received: from [172.17.0.2] ([172.214.110.75])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd2a202sm39956981cf.7.2026.12.14.03.34.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:34:32 -0800 (PST)
Message-ID: <6b1fd448.4565a6c7.271abf.daa7@mx.google.com>
Date: Mon, 14 Dec 2026 03:34:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2861223777317759388=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
In-Reply-To: <20261213-fix_hfp-v2-1-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-1-2c796cdbe391@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2861223777317759388==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1242453/

---Test result---

Test Summary:
CheckPatch                    PASS      1.80 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.68 seconds
SubjectPrefix                 PASS      0.24 seconds
BuildKernel                   PASS      32.21 seconds
CheckAllWarning               PASS      36.75 seconds
CheckSparse                   PASS      39.61 seconds
BuildKernel32                 PASS      30.95 seconds
CheckKernelLLVM               PASS      34.67 seconds
TestRunnerSetup               PASS      763.91 seconds
TestRunner_l2cap-tester       PASS      15.50 seconds
TestRunner_iso-tester         PASS      21.59 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      89.56 seconds
TestRunner_rfcomm-tester      PASS      4.62 seconds
TestRunner_sco-tester         PASS      5.70 seconds
TestRunner_ioctl-tester       PASS      4.72 seconds
TestRunner_mesh-tester        PASS      4.55 seconds
TestRunner_smp-tester         PASS      4.42 seconds
TestRunner_userchan-tester    PASS      3.27 seconds
TestRunner_6lowpan-tester     PASS      4.49 seconds
IncrementalBuild              PASS      32.40 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v2,2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers

1: T1 Title exceeds max length (82>80): "[v2,2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers"


https://github.com/bluez/bluetooth-next/pull/1369

---
Regards,
Linux Bluetooth


--===============2861223777317759388==--
