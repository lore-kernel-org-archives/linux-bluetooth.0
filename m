Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108255;
	b=DqcgPRiT0Cmx94m8tUf9eHKW0TBBfZyn8e6DKZwZ4GRQo2oUTOrg7srN5H85laS2RqEu
	 bhEOWfljcUi4ELdlAdG42s9IKIFWtMPrChTHN0wI1TAdJqTxeJ1TRV37FduogcSwdKlxK
	 ETZpE6vBqLXW13uxn0qnnnJ4kRy+WsPjYAHsn+1ov7uHzvQH/60hbxlm1BvkKt1iKQpv1
	 umj2clzV482yOt9OoFa3fJar1RoaELk4CnjIcFAST4OeJ7w0Tq1oSKVE2U9FbcYEE85nA
	 memO5Kq8INT7NaCA0r+ddCBcpQ1InxrhHFNUQU5cixi7rzt6q06WzPYw6DxWnINLcjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=It63UcjUS2bpTBxnDgIpdPoVEPbLvleIxdxrwRTDJo8=;
	b=n+U776Wk16QZpiM2TEt5vF+6jeh1jpgwIX4sa5fOOcV9y4IG8/35I+3asufodm6bp/hg
	 kro1Vm4yrNoTXafEe7lGboUsdRzomJHmycVqKVdKexBo+EcfB+ZHmeUEqsk/r8Zb0IM40
	 z+xJnZoGUFHM+Pi8/uepXFUYPWGFYlrQjzXb4CYkWhkW17gDTp9c7YWPS0b2d86aGT125
	 FRKmcFF3pWXt6uO/ASbDOjqonMyzzejCIKSOhqpPJBn8d2r0KfxqvVRI2mlRIr6YeFxdh
	 761+s0Pfs06iuP8wOlrosbpKpdDDI4dhWVCgbrfsnTOM2Vy2zNkP+8kQvJB6xt/J20w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0y2OHoO;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A61C606A325
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 06:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A61C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z0y2OHoO
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c4e670fc6so83086861cf.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 22:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108254; x=1796713054; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=It63UcjUS2bpTBxnDgIpdPoVEPbLvleIxdxrwRTDJo8=;
        b=z0y2OHoODhVELe9hvW6KWkNDcIXVIpZXUyYQA8cww15CF+ntzjyDKZD/PDWa3+Bo3Q
         JqoBcTwSxQw9Rth6SSoXkQ2BMIGjeXLq9c4jF+aE22oqRp234uZrHV9AksTgc9kWAwE3
         nwyKNTiMWzqxZ+NV2F8KE7o0xaSsfJLosL9qdXGcwf1MDaMautBIxGN3l0z+fpqpODK4
         yCkERtlHoRdC/KfjKuDSgUo6tFPZXK/KYPQcyG5RP6nPcK+H5vwLmxZYKhCE6MuN4lH/
         CCQWVDGvcBB9lzl8FBkBzhTf4Fxdy/ZU4AkYE5ddD13yrFvZEswiaR75WBIBL8fJZIgD
         sVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108254; x=1796713054;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=It63UcjUS2bpTBxnDgIpdPoVEPbLvleIxdxrwRTDJo8=;
        b=PYdP+d/D8b64IWXpyf9qkH/Y+2t6yOwfcSjSX4z53DChh52PBrTT4Ozq2cmb5leqrt
         9zVICekd6jZLT+SlwoGks7R50n2HUOlQa5aOQtumSnsdXQmvirrW2qIL2I+6B81PBKCJ
         rV0mAqMmwMZhHtuGrrbe03UPDrplEmDIO2HHRXuu1f6TGiqhNY1PF65b6WqPervXx4Ap
         +mEGJdVv6Zc7mmkIwjr4jOf3Ze47SE/kk5+UG7gbLrTG5YsPf4FrhGgEyxw0202YZ9SC
         +eZ3OVMP3JV9dvAddxGkffcwKwxz942Di2X5bZj684Wezi6JZn6YAdxH1CuqJoD/Ajnf
         1ohw==
X-Gm-Message-State: APuU4Z+06xgR+/PLZmPyTWW/exeQU5JfzjHHbDYTH+a23sInnVH3sGiX
	kNOnfgE4C920Jw/X3XA/99KBUU2/7B7N8Cz294NVLajcUhRThxcUOZZC+wYoEw==
X-Gm-Gg: AZFdTZcO62mgIW2hvCsdLZqyTCe5fYyoi0ZxkHQ4WlLafun+iloXK642HCWn+vYyyR3
	tp3+geGZdGe9Oti3GAzDzkkryQ7oXjpJ3MrNNXXWhw0KX8IYOQyadsGeOO8RzSm0YuZOJo6Qxtl
	HpJJKPgLPSIuS0ImzOi8lg7ye9MYMzMxI2nfmwjeZ4PgSprgVHNVAxbKSm725zxfQW/3PthRqYX
	Wmk0azYIBjBU9n9bPJmCfyzN0vTa3+9NJUGDeWQRoIyJ0jUuGsjeT1clxYpduSNSvI5UUfY4MuM
	yfD9N2OgrhD8JS4WRYfgc9a83pmmtvAzl7+oL5CPKpqa+tPOmzCwr7d/LeBSBblEoh/xSh99baY
	Wk0pOi7Rt5U3JCu5z7ja82MJtT8n9zXKXRFkAFS/6XK/jHtuFPZ5lca7ku3LQnoazr+TKafMUjc
	FhpvJsuZLCD2B8FtOxIigV3AmF0ijepn7a9rpfC69lFTjjhe1gOe3wrLOQ6qVJszzJqyQpwNJha
	Oi4OJUOu8BEPGZbdhB2mr2T8ZBTJwQcvM4kCwoa6cPznD2eSiGJeRAQwQMAX93Kqw==
X-Received: by 2002:a05:622a:4014:b0:535:a5fb:6459 with SMTP id d75a77b69052e-55d76a97e34mr656742391cf.68.1796108254467;
        Mon, 30 Nov 2026 22:57:34 -0800 (PST)
Received: from [172.17.0.2] ([172.210.142.218])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dc7a6700csm127892361cf.7.2026.11.30.22.57.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:57:34 -0800 (PST)
Message-ID: <6b0e6fde.4565a6c7.1c5697.7265@mx.google.com>
Date: Mon, 30 Nov 2026 22:57:34 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8753987107598057295=="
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
To: linux-bluetooth@vger.kernel.org, alex.zhou@oss.nxp.com
Subject: RE: [v1] Bluetooth: btnxpuart: fix power sequencing and baudrate on reopen
In-Reply-To: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
References: <20261201061237.1776685-1-alex.zhou@oss.nxp.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8753987107598057295==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1227672/

---Test result---

Test Summary:
CheckPatch                    PASS      0.73 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.33 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      27.37 seconds
CheckAllWarning               PASS      31.25 seconds
CheckSparse                   PASS      32.85 seconds
BuildKernel32                 PASS      27.20 seconds
CheckKernelLLVM               PASS      27.57 seconds
TestRunnerSetup               PASS      645.94 seconds
IncrementalBuild              PASS      25.58 seconds



https://github.com/bluez/bluetooth-next/pull/1266

---
Regards,
Linux Bluetooth


--===============8753987107598057295==--
