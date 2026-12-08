Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764893;
	b=sfaBMfm1EbvyjY6pVSDowoY31mOXrKWXKGOEbp2Mzkcl8Fi++iHWxGX5FcZ9V9MgMGAO
	 J73BkrUhRIQf19kxhnUoIAzYVFBsDodG9IU+LRQJ1olVPLB1GJe50yeJzmhK6cwxz14XM
	 lGg9h5X8HTwHYX/L3GT/MP4ZFIEFK1RBtB/L9MwDy4HvKcy/xHbkpIdkWa/1vmxO8Tr8y
	 MMZ1SM2/1T3Kr+/e1OOrux5whNQoqcCBynFQLc5Oer7T/DxmL7tzTRkZEZtDzJ17VJSwM
	 irj5oiFfTWHUVE7HRDpn4OLt/e/sRONkU92Li30jmjDBvUkdD8U4cAn409U/z16wc9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=1NaeGUo989CemuvlkPgSxd8gaYsMd8kk3A0O3hnvgRc=;
	b=J8rFv4AmFLhBomTsCmBA9zqZbUyDj01dEz/OH6sv7+WXiEtJDCt8gLpKaBmwncfyEW3v
	 ouu8mIt8Gkm7NNxKyw9GHKJP//coFqx359vuKXzfZP7v1NVpcyyzhb7pbJW3uwU1ET9/g
	 +oTG72GizSrO3Bm18lJ6QdXPEDXrDJy0KBlQ5DYlIhFkIlmLv7wUUojg8SIzjtvCm5UAy
	 iK6j4UVaG9ytZ5eLwEmtsgesvvrWz2pYmAzZ+TZXEHjKC5/ghxSFWT6FSpvFZyultpZsA
	 Mww/EiCX6z+FE0kbSjbcrarJBSOZ5u5ZmCUeXGKcxnY4lwYZtQ1gLxlLuw80L7sO34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYjheuib;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803F0606A681
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 21:21:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803F0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xYjheuib
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04ad2c46dso1868665ad.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 13:21:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796764893; x=1797369693; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1NaeGUo989CemuvlkPgSxd8gaYsMd8kk3A0O3hnvgRc=;
        b=xYjheuibgF5IK+hIvdMAuYCuMwNb/VWfpG0yJM0oOUC9Y6xZVqbpODVq9+/931kZwO
         Gu2dvaAYNv5EQon9srXT2rWVIdwRHDLYX3Cv5meJMQHPVvaOYPJClOYdDq5+Cu83PI1Y
         8rteoiJFvECNxnqwj4CxvHHd8ZRlLm7Bm+oM2hBjXkdrt3yV6pkUjg3eFtCGAKrZIZwT
         +cIkhn77ry4LoDIJk0KcallIG7LijC9Mfh8gEp04Cwgn5kNNGFEM1pbYu7d78vTTigOn
         gFi9FZ7zDXuM/lzk8596la75nuvgLJPA7KAUZpnQIGNBEVqd/IqDU9n+9EezzKE7MVjb
         5NgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764893; x=1797369693;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1NaeGUo989CemuvlkPgSxd8gaYsMd8kk3A0O3hnvgRc=;
        b=08ADfpIElzznxFeiI/oDoTuTunR5kkwhWrImv98HxUqo72eE9AzUAjrJ+J4KVPFFSb
         /Wd2b9AsffoavAd6dy8f+VI7uD7EchS0w7U5gG4wOZQxOVZfKTmuhnzXyu7QnYuyLXrH
         wog3qBWBDJ6hyxZYpuVi96vQvi25olEN+3fdMYVwTH1k4GzQxgZpIfrk0+lxG5M3sNdl
         dzZbE2eGXG9aqzuh3V9smujhVXRr/CmpL58/jqO6FcSn4eTQJ1YfmkBOY15lNgtjRbGS
         UksgHzRFYyS94zKq4ajXtegvSyouDz+qRQ+Akm1z7A56PUNaeLJSrZcZilZ7nBNJnsF7
         PWCg==
X-Gm-Message-State: AB4q+uFtGb5+Kfu4FivJnglSfXjFGe+nDUyH1JoqPOpb5ikh5ELnxO9X
	BX+ImlibNOMaxifSfk9u7HkyOOnnjKH9G4BrncUcyN4crCNl1aQg6RylSjgtyw==
X-Gm-Gg: AZFdTZdy4UCwC2UHhbZGBzkpYhc4m0hdsl2iMgewVCw/rv7hYJFDh9YVkKEQEksvEfN
	GxyUit/xw42j7xk93ionFhp6VPiyodqDKc0YNy6jqAUWfZoLv0/6EYcGf0b27EQb+QDilwfWesF
	EB2CawQubgNbep8KYwy3FuKC49bpqapjpjqJPQcyAgMilq+duBxLGKubdhgnn/tsd910y1+0Dj3
	F22FQwv932Q6pi+dfiFpFPYXtYoFAvO1efqQreRKDlH6n+bbb7WP38rVerT5v/vtOBQaPGg7IuT
	dVkYnXIbp0HWXEJsVoraAgSJ7WIgw3KDZvoVZJFf0Ku+5rqnA10q7Ve2L8+suCijy5Ho+7Y7hmc
	TO6x1XJ3vDHtnQK0lY/StFYIb73ww0Sx/R5Ck/C2xwDqmS5UXkEtM+7NRdcqgv/p05ghSJkRGDw
	hFIetyCxOkP2FBPG5EG5dZv6sB6Ga4tPbEcsCOJjZoS4+YRisHBdd4G+dvzKhUtp2zvP20w3OqB
	uJs7oJVKh4KpnD/1q7mUEZWAtlseItBoC1uq4VrEju4etoRKSWqr/PSK3saxqXr4VUWILcj8mjE
	lKmtsLldneePBnNmPr65OfpePD80+bFnhZDeZw==
X-Received: by 2002:a17:90a:d88c:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b86f33b620mr977770a91.43.1796764892341;
        Tue, 08 Dec 2026 13:21:32 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-53.us-west-2.compute.amazonaws.com. [3.42.157.53])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm5919273a91.17.2026.12.08.13.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:21:31 -0800 (PST)
Message-ID: <6b1874db.295fb6f7.3c8c9f.fdd3@mx.google.com>
Date: Tue, 08 Dec 2026 13:21:31 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7868749839154640233=="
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
Subject: RE: l2test: Several ECFC channels and sends on demand
In-Reply-To: <20261208134124.2073685-2-simon.mikuda@streamunlimited.com>
References: <20261208134124.2073685-2-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7868749839154640233==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235716/

---Test result---

Test Summary:
CheckPatch                    PASS      0.87 seconds
GitLint                       PASS      0.64 seconds
BuildEll                      PASS      13.59 seconds
BluezMake                     PASS      206.78 seconds
CheckSmatch                   PASS      187.30 seconds
bluezmakeextell               PASS      66.19 seconds
TestFunctional                PASS      933.44 seconds
IncrementalBuild              PASS      212.49 seconds
ScanBuild                     PASS      702.08 seconds



https://github.com/bluez/bluez/pull/2998

---
Regards,
Linux Bluetooth


--===============7868749839154640233==--
