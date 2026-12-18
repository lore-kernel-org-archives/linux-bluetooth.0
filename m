Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621786;
	b=pnsgyX0qsisuvgBd1edpNTZUvntnEKhoX/hScYkjO95yhtlKUjJfEIBtgjmSW5qxH5k6
	 hOqTl56hY+gsaHywYkZ7cVDebFbaMx83M92VcB7QvAFzpWo4K7KM6gCTpwN/cImyw6WC+
	 XUyGNqjifU50XVTma9Ccx3YSQhgtv1qoQsVo/zERvC2Vat8Y3NAXSrSXbLsf6oHnSH7FS
	 DU0aRTX5i2n7bu5P4nN7W3WPAa7T+0g1hgcPGbd6P8tANvbXZDD/h96aLo4PQ3ZU0YyA+
	 II4j4eem41gAUlpJ+1DKSfksdTi4QCdTGY+bYukIpLFpnfcJ1gHdaeuNUTgXt7Ymxfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=TKzsOAKhf8ppLfdXLcrUELIpTz/RAXvqKPJd9ykG/YE=;
	b=kHu4iC+fSAm69Hpw0xJGL4kiCv0J33iPIpUL9rHf0TICJDRIibmMAbHmVa7iCdq+iqcb
	 E5cd6QzBvk6DYJR2N7GIqa0MfrtrX3953FnCt+PyajvpS18L+qpOAEoOx9Ip/aM7bTLRR
	 TI4RDW5vRurhUfcmp+A9hpJT/WlHttYvdf7MHVgS5/0USPxyVHt2A6DFV1g3WiDFTmwmy
	 jCeImpSATY6GRPp9eIj5qX+olYeApBr2CFTD1Mvz7RwOInVIpGWw0BpMzZyLdJw27Xn0q
	 MBA8ZhYqRsVxresY8PF7kego75mpyg/KMTV2Aq169UQNYFM9WLFFO4vuCgKk1w73bLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xM6nlpJv;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A12A606B250
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 19:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A12A606B250
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xM6nlpJv
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1055641a91.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:23:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797621786; x=1798226586; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKzsOAKhf8ppLfdXLcrUELIpTz/RAXvqKPJd9ykG/YE=;
        b=xM6nlpJv58eCL9K8L7X6D1elzHbc053XJoVH/jFMY5NAUXkt3pTHov/iIfo8OeeiOm
         m10La7md4AtRHCyuSK21Gd1US4cS8tQoUckfJpwaQqRmA7uLF1o8lRx2qtJkeg9y0Vcz
         bdLubwhvUAHtx2XqsXXzAaWKLm8ShTw4nMsdrxakCCz6ni5bkz1osLR852Kpapqx3qZZ
         P8fjH4x0N6WIGPxEeWjSQ84rX4iuZnBG2zQtheC2Ekl+hYHPXoxnBVOge407oFYpii2A
         leiLvON0+1iD4RzL1CE8pkMy3nmq6l6JuIrvnNTNYM5szL+x7naybGPw/2vQlK6pzyVw
         5jnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621786; x=1798226586;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKzsOAKhf8ppLfdXLcrUELIpTz/RAXvqKPJd9ykG/YE=;
        b=JbAyhLGeyHkmL8TalCskNEzKo4SctoBCc/JkprG+yBjxuGv387TjZMCdKEIUAZ9BVG
         FgkJ0tZW3S5ME/En2lyw+potehYKBBvx3ZgpDPtCBDlkJEKgCmimhXRadwK+zMaH2FV1
         Jt5uZ6eprPk89J5Ux6gvaQu86CIhpaNXnX2llmh3yQpeHdhhW6A1AJrRJnB57fvXcWV4
         oM165j+pCWH3c6bvDxt4hfrcJ/YsSSaADsKFGbYt5DkbZoK5ksoRsNobmdcGfk+Bkl1v
         Dl22fhjd9NkmIDzjBgZ4OiR8PhED11iuDLcsMba2ituqefBh1VQjRScfqMuslmLDD+C0
         u8Og==
X-Gm-Message-State: AB4q+uGN7cpM7yh/IJT2PqcgMF5nmLIl2JqQ3DChremvCTx3o6o+dBuK
	33PFE/adykw747ZDXL13JZlZR35CiJfSD/zV39v38ZiO8Va1pAbiPn08V7X9Mg==
X-Gm-Gg: AZFdTZfQNYOD80aj+3Qc2mCgu0YfKyYI9IFq+1CsmuPF0tLxZwqekPLbqS67piP52Xr
	lFIukuWXmXD2sU3gpgzvjiamftqX2fuWzagvDp+H2kpVMqrvlnh4lEu5C+VWq4h+SuDYusZkikM
	Fi+UYMJpLjv0ZtkD8q9mirdX4jwjfCKaKSf31BNGv81q9HOmIiuZjFA+Fy36Y+bGm8pBtANF261
	DyXP6scMpOgIElBOixpJcT7tDnWQwMe6PjY5eCdQnKGQnNij77UqEcNAk1NqpiTbUtPGoNp1kr7
	TNf8zod5ItEvC34WC47+Wswy2+wiV1NFXQ8pxVkCGF5f3nCLV7vJnGwtulwDob5vTCi2iW2j6uq
	8nxQ4lZZy7a1bIFBbC+K7fniaNIVVds21shcRTrp5cU355Ix5PHlCrpdPzVRAWCQ5g8cxfH8zEV
	QbzrvdiMmZoRDJ78656oNukwSoyRX42v/qILQsPTy/lBeRV5B4AQK5pDOZ5czwmEu9DsFvUU/rg
	2TsGMBvstFHo8BJCmAVK4U33u/rjtrwBci44SNg7HIdzXfv6qHOdt25Xq6ydN0UuD93NIKOJvj+
	kKID/PE=
X-Received: by 2002:a17:90b:4fc7:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b98f69a97amr2470460a91.30.1797621785684;
        Fri, 18 Dec 2026 11:23:05 -0800 (PST)
Received: from [172.17.0.2] ([20.99.237.47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a90058sm753439a91.12.2026.12.18.11.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:23:05 -0800 (PST)
Message-ID: <6b258819.cbe3d156.13cf64.a44e@mx.google.com>
Date: Fri, 18 Dec 2026 11:23:05 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2250623590475673718=="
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
To: linux-bluetooth@vger.kernel.org, asbjorn@hanafjedle.net
Subject: RE: avrcp: Target fixes seen with a car
In-Reply-To: <20261218073519.2712548-2-asbjorn@hanafjedle.net>
References: <20261218073519.2712548-2-asbjorn@hanafjedle.net>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2250623590475673718==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247630/

---Test result---

Test Summary:
CheckPatch                    PASS      0.89 seconds
GitLint                       FAIL      0.60 seconds
BuildEll                      PASS      16.46 seconds
BluezMake                     PASS      235.67 seconds
MakeCheck                     PASS      3.37 seconds
MakeDistcheck                 PASS      121.55 seconds
CheckValgrind                 PASS      125.60 seconds
CheckSmatch                   PASS      243.18 seconds
bluezmakeextell               PASS      80.92 seconds
TestFunctional                PASS      1621.36 seconds
IncrementalBuild              PASS      252.17 seconds
ScanBuild                     PASS      883.87 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[BlueZ,v2,2/3] avrcp: Keep notifications when the addressed player stays the same

1: T1 Title exceeds max length (81>80): "[BlueZ,v2,2/3] avrcp: Keep notifications when the addressed player stays the same"


https://github.com/bluez/bluez/pull/3070

---
Regards,
Linux Bluetooth


--===============2250623590475673718==--
