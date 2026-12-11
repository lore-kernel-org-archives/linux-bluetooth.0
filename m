Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951802;
	b=32H5bVqvPvUOlA5Xu1zajuLRo554R3cOEwCTMZiOsnahSgx5hs0G59aHYdvMl5TejfLv
	 /s+4poJkFLYqIZAG5OciOJCLCVcw0D8cRnE76QORJ8AdORfGbBnXyI3DJbn6GohTyKy/h
	 dV6yJM7wF19LkRQ0VYLlL7KzVzl6+STiJUP8djLtifXwYctpD75IygwvD8jwoNp+ye9+Q
	 CDXZqK9ox6r5CGOiTNDdFLJIGA4aiXYnqikR9oXLxczwL+DJTxW6RBmFRsnfS5FralHZ+
	 hUPs4ffQtvJeFjrZa8EkOhNuvReOPIy9ZeiCTPjlU+46RWeZQfAhorH0dRHSDZgGyBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=6aS438IxY2zz/eauOFlWQKp1hnK5F6mNdytDXNNP3kU=;
	b=mcyeicZez3859cifmaY7dGZWB89SxzwNEU0hAWDEsCCUbssYqq6+dFwsIf6Jds6ztkkC
	 3lCowsoHR3LtVg7XUpqoSEMOrvlbVemkfC6wKgmgkfFNH3v81chbUmutdZhm1ILX0WsUV
	 fF73TYPcXq95WJwScDcnqgXuEYXsxMVOrxUexx56yCB+Gdh92kd2b+eby6z2SDVSKE5X7
	 4AgCLZI9UtBoLdtUUcWHob3V+q7olvokl7mo+a7jyFct/ES78wgowMXldyCOEeeCzogir
	 KVQGiFzLPg/I583mJ4xoeeAS6Qrq3qup6P4fMy8Y+LSPZyowV+5bD7Q0JIs4cAA0sqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8CR0u7x;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EE9606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 01:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8CR0u7x
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf36e63so541799eec.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 17:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951801; x=1797556601; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6aS438IxY2zz/eauOFlWQKp1hnK5F6mNdytDXNNP3kU=;
        b=U8CR0u7xlNnJjldCDkQsux115H91tYO+AgxugkztddsKxfuQdiNOTz9PnxMR1atzhD
         /33402ycN/eENZh5HEV39h0ASJKr0ta7MZOn9bG4nPaDLaqE3PtfC6M4hvWu78LVAfFT
         fCmWCKtO5o2gd2yAodNA2v6IoWoLLBUs3CmElcYS/QBzuRj43Gey0/xQY8vzLtd4/kRQ
         td35oYUXRpx+W+JWcyjNRMVvuHW3NU15t4LtuPWabDrNIaQB3qShFPgoslcRyvumgXzr
         Dl397sfPMxXbNA96fhV72D+dQBf/YUt7UrmbDPtHQoDUllFkBhY3BV2GOGJfAStLGTmg
         ye2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951801; x=1797556601;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6aS438IxY2zz/eauOFlWQKp1hnK5F6mNdytDXNNP3kU=;
        b=YnJT/nBx3bd6T/sxRmyB6cPRj53OxrrM0e0J8ZHEbDuN4TRuStsyavMQjVS9O4pvBs
         LYVoHzUTyS3Y9YvUR9zP8n/OPq2MryoihyTp1dps6E+V6hFFsmAds4HG4y6QWC5ypLBW
         /mNM232uKxRHChQTA0Z8V95VD8PO6xsU1S0PeLMMFjR3Ju3EaDHWQbNdVVxh+vJuKWB8
         jdfR5rvtSFNqH2i8OExKCh7cDho6/bJKoUE0CgM4do50apCpkt215CBNwpBKx4xYXC1N
         IWlJSfdcNJfga4aycZ1SMgjZP0Wilg4drtIYUwFiBJ1vennXfq4gewsua8MrJ3SvarcY
         H8Tw==
X-Gm-Message-State: AB4q+uGqxUPIsH+2nXav7n7ip9dVAKuPCvswqEWuA+qSuBeVHl8Ty7rd
	6pILSQ4/4U49Ke//Gke96uDi2x/iCJ2U0kWaGX5EcSfXUBwIltLbBOmuspoaJZn2
X-Gm-Gg: AZFdTZeOmjzoO5C4dwS7KGGh0M2qdBAXl08Sfm2UsdJWwEf1W9n+Cycwwdlq1JYBL6T
	hTrOzWGaB2IrZn3aS47x65gaxxxvdD3DmWZ/wCre8Dtr2ml/4fmRxAVWAiE4E+aRH+prUXkL4hL
	sEd+kpMq0xvnPjciOyKChqb/Jtet9bsNTDfewbBsf+ettfj+Lmq2qvqegkWSKlQQgV/EqO3UBGF
	iDQnVcd01KUSUNcc8WP6mfW0Jyx2XwicHzMeA40rdjm65FnOokFLl3HIYa9gWDkOpkg16ziS9m2
	ALvfMPYaKmlqlxMGGU6Sy2KP+UeuhwlAQevDFOw7hkG+5yOfzTCz6RUsd57ct8bipXWXKG4DTyM
	ark4h0M4mf7jfbtK+GezEDqpZL+ayVUpqJTOzB/IHSDcKo2HfxmA13ZYEq58H/bCBe7jkL/xuqv
	KuDn8E14rb+FMRhc5zPHPIMmQxurebc4M3fXDdFIw5FnUbYkDS9nZ/iqSO6KvAwFwg0Tq6QTzYh
	+bC/X5AB1KQMj7ZfutjegQePIIV6Hm91PHvmcUVX43jldP2Gujww2DjOSn3IA==
X-Received: by 2002:a05:7300:f190:b0:383:f646:9feb with SMTP id 5a478bee46e88-389e34c1c03mr996211eec.2.1796951801160;
        Thu, 10 Dec 2026 17:16:41 -0800 (PST)
Received: from [172.17.0.2] ([40.75.153.33])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c0931esm198002c88.6.2026.12.10.17.16.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:16:40 -0800 (PST)
Message-ID: <6b1b4ef8.48d69adf.f40e3.abaf@mx.google.com>
Date: Thu, 10 Dec 2026 17:16:40 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0000087154833237227=="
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
To: linux-bluetooth@vger.kernel.org, simon.mikuda@streamunlimited.com
Subject: RE: [BlueZ,v4,1/4] shared/bap: Remove broadcast sink PACs in bt_bap_remove_pac()
In-Reply-To: <20261125170234.1648990-1-simon.mikuda@streamunlimited.com>
References: <20261125170234.1648990-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0000087154833237227==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v4,1/4] shared/bap: Remove broadcast sink PACs in bt_bap_remove_pac()
   Pull Request: https://github.com/bluez/bluez/pull/2926
   Created:      2026-11-25 22:47:39+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0000087154833237227==--
