Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350528;
	b=F4CUvr8n//mDs6Hdv+bi+sxJMSaoQxI/9usA/bdC91KKVqw5xV/J/HetTjNvBXADnW8Z
	 yfvZYz1WfKNmghXyHoWqurD0yYRHKiV0zK1JeaMPvZSmnAJE55Jp1oCtynQHt29wM+m92
	 xYWWnYxsOenvmyzUOYaM5G8lvNcOAZmei+YC+TScWYDQ3Lf7HTqHyC3E6bwgIcRiekZbr
	 HOFC7BGtA52QIrwj42L1k0QleDZgCsVdak7GOMzjhCm5Ufuvggk4bspEv4/3xi/as8raY
	 XlarE37keMgIKTEezAIGBNN1BJ3e7wdGH+naGzRg4FLFm10v2PFBMCTwo/Q3VP88jgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=QzgpEB0gABugO8Gzxpyy7cszrFbUE6BaMFwR+HYRzRs=;
	b=gGnfAWabeMEHS9Pwv0Skod48nuzAGgcte9JGaXFOc6bnqoC3Z/QH8tAyGcOzx9a/h/cK
	 f7C+3lxpCS59NBTr87gENvf6WDCoq67khWPMInYZRpTIumfTEzjcq9rxkp4Wn2sDz3l2j
	 JnBFyjvykOqZrWN0bPV8EtzVV0l54Osmb4398MDq79d+tAGFFVlS1n2OnBtgO/u5J0TZk
	 uOflsXXvuxYuqx+OnOt6BfNag1hpI81Eb7lZkmm3XD1H92EVrsLRagpUlqn3LsjqVf09O
	 Uh4V6Lh8sJQCrZRBN5mf3Ka1/SH9ARMILyLOb0PMIDY/oNY4vHEhueoWqgV0H04wdSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iYnyx/TU";
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CA0606A683
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CA0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYnyx/TU
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55d2d380f6aso3879611cf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350526; x=1796955326; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QzgpEB0gABugO8Gzxpyy7cszrFbUE6BaMFwR+HYRzRs=;
        b=iYnyx/TUe/IYGlgFktp46BdTnoA5s5HMA1DGbid22R+jikeSi825SaSBO/B5UqP9BF
         PA2M00terQlcOW9vauenDmw5VL6LP6AOZk9Q+XOGYVqHwYTHyhf1vOsNAME1Kwy/cspW
         mLK0KMD6nDPOlABa3k/ivO0aru8ikIxo2MSM+xRY0nbu397IDLkD0DzImxwY+f1OjXku
         E+RWba/Z+sa3oXpI1W6dfhaVaBwRcnJQpSOp9jl8Yh3ijBG6CSV3hvUfEt9A45k3BHqI
         M3kN9Q0XepZ2nu4BNfvxPoS5vAQ09GdcX/p5/UGbKVVEekUJffumjU+NNAYeJkj5Y8KN
         9Xjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350526; x=1796955326;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QzgpEB0gABugO8Gzxpyy7cszrFbUE6BaMFwR+HYRzRs=;
        b=fXFx97nPkdwm2QxCS+pFVjXlaHeVb92+cmX2U6q+9m5xUR7EPn7CkgArQOM1Gkd9zi
         uNaKwnD0ScbZhhsFhCUzprIS5lHEVWU+SxBfyRIS6T1N0RnELHea68bRp70QVEUL2Co+
         KXo4T7vWYth6L/ToX13V6bQ/PV2TLZzLBLXDDKmkGlhPGug32+vOkJu0zk4DMPBC22Mm
         P18NhoygggZwggesOvdj+QCkit87utn5xH0ee11sgkkw7jZNWvsX4EPeyM9GgSTVgKJq
         NQGguedZb/9+70+6IN3CQP26IStDPThsrJRRmp9tDOHVgsKrT4dH4LZ9StTTgHBTxH82
         f6EA==
X-Gm-Message-State: APuU4Z9+Ola4sfPWinhgirvidAKVhtdTbgkMXv+zJXuSCRE0NYI72i3D
	TKZiCzyozz3uSSJl7BV7mT4guEgO6qO63e2tQKtejxUwaVMO3X7QO5t8vqsjHA==
X-Gm-Gg: AZFdTZfPjznJa53SF9ClmmjZIWJ9meCkyzcAh1HcFXFRtZ/ZxhqqLWL+dh0b8CafV7p
	ocNzgovyVBac4iwlNMrx5jppTG8+Q4xUVcU3pt97W9/JSkkzr+ui2+RJKsv19cNwGMxK8hE1FlS
	IJTSw7ZRCqPB0NKfoI0JtylJlEugF3Rl2AlBXVPE1i4yn+vyQT7GYPkjiHKOiDZhNhRFECsD1YZ
	xWGLvstfiKyhWpKY5X6ajUMMhI9fzD/ha4dl493hevpnHASBhJUd6ZenCaiM9lbGO1x4D+U+syu
	w6mjbrCaOxt9pZ+3gdBhJy0MjkgUL3409sNGysAHjt8huNSySwZII4mpuCFgD/UVnCbx/dabyIp
	J3fBEpzOnkGVoQRIYNJKIQ4Ln2KcsoTWTAtjl0GJ0voDiJB1g3irlAWzRoq6E4znu3iIHEu1q8p
	/rbZ8sFI6A+yoC7LFiYC7AbTNtjeIIDG7bcnE/VbVvuCuZ0/uLXQnq+rzSghR4NhB6ft/IDvaZJ
	0XRS+qDkuo2PNtrQCHX/7ru3fs4b412Ln2o/1ybs9yx3Ntim11a2YWxcv1mMHz5ID52/xf1xYPF
	+n+lfZQfHg==
X-Received: by 2002:a05:622a:1aa0:b0:536:d47:257 with SMTP id d75a77b69052e-55e38d75fe1mr8288881cf.51.1796350526149;
        Thu, 03 Dec 2026 18:15:26 -0800 (PST)
Received: from [172.17.0.2] ([20.127.214.213])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366ab70bsm8316871cf.29.2026.12.03.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:15:25 -0800 (PST)
Message-ID: <6b12223d.a56822fe.129b2.a430@mx.google.com>
Date: Thu, 03 Dec 2026 18:15:25 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8223494649770364190=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: Bluetooth: L2CAP: Fix LE credits resuming channels pending security
In-Reply-To: <20261203204620.930964-2-luiz.dentz@gmail.com>
References: <20261203204620.930964-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8223494649770364190==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231100/

---Test result---

Test Summary:
CheckPatch                    FAIL      2.04 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.66 seconds
SubjectPrefix                 PASS      0.24 seconds
BuildKernel                   PASS      30.56 seconds
CheckAllWarning               PASS      34.90 seconds
CheckSparse                   PASS      37.60 seconds
BuildKernel32                 PASS      30.85 seconds
CheckKernelLLVM               PASS      32.50 seconds
TestRunnerSetup               PASS      745.84 seconds
TestRunner_l2cap-tester       PASS      14.94 seconds
IncrementalBuild              PASS      35.98 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v18,1/2] Bluetooth: L2CAP: Restrict LE credits to connected CoCs
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#128: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 29 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052135.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[v18,2/2] Bluetooth: L2CAP: Keep credits from completing security upgrades
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: OpenCode:claude-opus-5.5

ERROR: Unrecognized email address: 'OpenCode:claude-opus-5.5'
#127: 
Assisted-by: OpenCode:claude-opus-5.5

total: 1 errors, 1 warnings, 0 checks, 150 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052136.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1283

---
Regards,
Linux Bluetooth


--===============8223494649770364190==--
