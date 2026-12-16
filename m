Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463158;
	b=jlND1rwFG9OcwqOFmkGtr6KyKty2Xm7mjaH89/pQwkT9/slbeUbgV/Ilx6dOFjMyKrDB
	 47FwJ/ehlwWgcni4SD3MWBGJUnOCLZgOotey75MZ+HYBJwr7alkTb6PUju1uhykjq7pBq
	 L3/VU90xNmZvYLzVMBispMcrYmvSoa4zFqLGPP/RXqHMt05LzQLWz49Rd/AnvW/LG5dP8
	 k8PgIgeAQxMvUvpEEOqqkFpLd/zGYG6Zu/8brL88HTwqjxWCsXCMbnXtsq9OOPk2P86zA
	 KmG8n45U0HqNA/NBL644OzYLQ/lhJtHPIKAqgGssh3PHZLDvb+Q9dRWO+QhbmRlRbIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=27UhnxxnXtkg3FrxhrPFDhRqUz5nKEAJ6khuzr2KuVU=;
	b=UjAo6y1oyCDIjbY5IgfEx5+bASn/aB/xk5SbteEivSczaUgcy+3+GGvH44AC5DRIzt7q
	 58fR5CNMnQ3m3sYrZlt3JgIbJWFTekjL15CILKTYgDe/BUUXbvRf3oHbH1Hg7KL/+LUkD
	 nIpVzcEeXFyL9zROBddzYwc0pE9g1iQ7vt2Kaccf+Rs+OR6B78n2XKYnKGCmGHFE1vNmo
	 vdp4MVUB7LgXxaXFeWKLOvkKK12CoLhhD/qv2OPBn1722pANfE9jCMnG/3nSk6+DB3tRb
	 a06HJKx8Iylb7pAi83wSlc2DS0s3geJgGNix6aemioW7SbKxUMchAvRKci/KNveCUQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i63cYEvC;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B46606A33E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B46606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i63cYEvC
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94965745d92so19792085a.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463157; x=1798067957; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=27UhnxxnXtkg3FrxhrPFDhRqUz5nKEAJ6khuzr2KuVU=;
        b=i63cYEvChV8+R/BZwLV7kG9stHBXAybmdxQImUINMxdVky7EOep+trXHkbBQeVubS6
         XufEfggDqFvpGNz0dXfLETZk9C02lr4xnWqaqjoEryHBTe+wSEG0VHj16eFt950ZlLzx
         hBE2vzTTw0WP/mGuYkgUlemdQaXLZFvDJDG+bAL23WkOyfA5Oata1Xxtk6K+RdPBltWS
         xH3imCZcYhP1aPmpvIUln0umKHYq/KoyKiM4yaT4cNTWv95/OcEPLSEu2LT58dChzqCg
         cMGT+Q07Oj8WB9oUTKZiDUoHQQlxfxBJ9+iUhGd7aQQX+PDdRZvg81y0Igu1qAnklDrK
         q+cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463157; x=1798067957;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27UhnxxnXtkg3FrxhrPFDhRqUz5nKEAJ6khuzr2KuVU=;
        b=QOwleQR3M+b4+suuDGHvEqcqZJJ5c5/uu/Z8oHj3zw8wSfwRhFGQiaJitjrZ9pnUnl
         LO/krRCb0iSq1lxdEQDdb7dBlFa/RjivR1BoSl4X1Y639v3WBGlDlFMjHIR8OSfabxQ4
         u0DYEgJdadPwfwaaT1cEaTnR6wnNdzSuTF+WIymbKy2TSduWW562qrCNfBp/zUitKHEW
         YGwJkz+Vft0Ipwd2+jOAQxlcGvRSa3jq8Zuzzv9/hnoi/qSjJAhSJhvRPd6bcKDtKIKl
         kDvu2KlFrKxga9tgD/ptQPTz6U/mtLGTaoM9Q3GGRI8wrs3ehkS7yc7EOudL5gFnw6RF
         /qZQ==
X-Gm-Message-State: AB4q+uGY8sC5LcZHGQwrjaZpBYfrP6rArWYZvu36XZpzh8s7yQ0cxbE8
	Ol40zh2/MQcOKDQtcgS9DI74kcWsaaibxhlCxmVe1pdGEI8WU83+5dxVAIJPQg==
X-Gm-Gg: AZFdTZcBToJSY6bSMuHq1aroGsBpWvP5gecCjacSl1z1OVEtV6VTus5DExX4D/HbBiL
	HSJhBizRmZmrFVwBvClHEi1pTHIhH+U7cbH/BHplrGI0DeU6o7aKc/nxRgx/V/izvxn387bk9EN
	HkmwRvCfNrLuqVlkxAmN4f1ZVj73j/f5VCvJnW0r6s/GGcNCTrxGRYErJ5bZZ9TL85H89Kwkwqm
	ybInpj8X0q+AdKzHHxjjk+6uvX89xse4+c2kainH7RNr3MrDJOc+4AxjupzT9VVnRyayyjzrFRl
	l23cngY75F8jRRo1zoSAgSUZWwYsCqZJaalqADHMyzHp1RuYYJElKaX4AS0m7eUDPfZ1O5M9Z4G
	PtvfV/puvfEY8ULhGOyFG0q7D6Nc04RCRWsqQQ2TbbJ22wa5sScFDFxlkbv1ff0x+jNjWKdYIwh
	M2sjcdYCn3QPC291egC87Eqwx2MJ489gTtddl+QFD8pLFMe4CQ3OZy8vKXNnWfxZqa3S5mw2TOw
	iphOubbUU2DU5uN+PM2pIssu2QQFNrw+Ay5YiaQaf9z9A6Wgd/LQXUWrxv//I50q/P0EBihmPC3
	/SeuexMDNg==
X-Received: by 2002:a05:620a:458f:b0:94c:abda:7256 with SMTP id af79cd13be357-94d490597b1mr846374585a.50.1797463156938;
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Received: from [172.17.0.2] ([135.119.239.32])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3de6aec5sm288840985a.10.2026.12.16.15.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Message-ID: <6b231c74.a8805e06.114177.ecf6@mx.google.com>
Date: Wed, 16 Dec 2026 15:19:16 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5838393746926650614=="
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
Subject: RE: Bluetooth: btintel_pcie: Add TOP silent reset
In-Reply-To: <20261216201026.345685-2-luiz.dentz@gmail.com>
References: <20261216201026.345685-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5838393746926650614==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245915/

---Test result---

Test Summary:
CheckPatch                    PASS      10.50 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      2.00 seconds
SubjectPrefix                 PASS      0.70 seconds
BuildKernel                   PASS      30.17 seconds
CheckAllWarning               PASS      34.38 seconds
CheckSparse                   PASS      37.47 seconds
BuildKernel32                 PASS      30.09 seconds
CheckKernelLLVM               PASS      31.31 seconds
TestRunnerSetup               PASS      712.81 seconds
TestRunner_l2cap-tester       PASS      15.56 seconds
TestRunner_iso-tester         PASS      13.14 seconds
TestRunner_bnep-tester        PASS      3.28 seconds
TestRunner_mgmt-tester        PASS      88.81 seconds
TestRunner_rfcomm-tester      PASS      4.61 seconds
TestRunner_sco-tester         PASS      5.72 seconds
TestRunner_ioctl-tester       PASS      4.79 seconds
TestRunner_mesh-tester        PASS      4.59 seconds
TestRunner_smp-tester         PASS      4.43 seconds
TestRunner_userchan-tester    PASS      3.29 seconds
TestRunner_6lowpan-tester     PASS      4.52 seconds
IncrementalBuild              PASS      40.61 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v1,6/6] Bluetooth: btintel_pcie: Add KUnit tests for TOP reset recovery

39: B1 Line exceeds max length (86>80): " create mode 100644 Documentation/networking/device_drivers/bluetooth/btintel_pcie.rst"


https://github.com/bluez/bluetooth-next/pull/1395

---
Regards,
Linux Bluetooth


--===============5838393746926650614==--
