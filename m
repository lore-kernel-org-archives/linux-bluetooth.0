Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979337;
	b=HvyuFa7DHGsS/SNWVcHiklVeOac0Pb9cXQWyR+titlBSA1ITQtX6osfyGhkbiJYyBEVV
	 W1oySL5AaSC7BNUGAxBbbfp8jLj1KHwNoc09Mq2Hq5FJG1Xcfydudt0d9u2mKzmRIto13
	 M/EqraH8PlxhnNb0U64M/nhAdqUdFGJqy6QzlnskPjz8Y4PTD5Z8RgfElho+FqzRMFs6f
	 XcAvboF0gx5YydWy7QkKURum95pPpd6I8h9pyM1yc1mCeeigxUe9uEjihxNe9rOnYXTiq
	 UgiGvr0jQGu+i9JHPNjzuQpRaqFnzW+Xe1wzq1qgZl6F0xBaWN48i8JzT3eTdTISDrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SInNA4qCIvVVBEN3PMN6uRx7IcmwpMlMSSTqM5O5+Uc=;
	b=O7Ec+fMy07AjcBHRleOYaO4Pbd/p9B+g49ib1hNVZ7Os6SrevLU3tzYIHvl0u9ivYF+Z
	 Lto8ADBgVbXSSbwlZOCVIY0asqP//iIF5nksuR0uEdONoRaQCdWBJXEQEuem85kZQoO4L
	 7iceLFJNr9Rxj5i6J5OCLdVs7cNX8NWny3KP9cB5FBMDZLyBhVkJ5W0jbnNQogcy6mqHY
	 w5KAf5EOcQF8PZWFhuRQh8oM2/vO4s6gkeUuHlu+36vr1MPt7Yih5SfjlzJ89rpvCjixs
	 UMNN562XoVbBWVjw7cdwjHdkrocIuFCB3GQxDp/MAyDox0Tmk1RDs9f1tt69HgVuyZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE40wLPX;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02148606A68C
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02148606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE40wLPX
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so438586f8f.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 00:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979334; x=1797584134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SInNA4qCIvVVBEN3PMN6uRx7IcmwpMlMSSTqM5O5+Uc=;
        b=QE40wLPXP5Mju/9i3dMpN2wZCtu3IJElMM//FbvsJiae5WLOJuQDebL7Ef5cDjJaNQ
         0/rS+8VKCVTqiJKq7ysM+FnAU3cVoY/daSzkgGlvC2N/DR1zE72l+vB4+HTXyqes5d1P
         tIiVlU34xnaKa02nXZC/GOf1LrRzaRhoN0J/6k9z6Fwso6Y/piqX7WoFjPEEN4rQg+J3
         6IUFqrSHdw/DL2N9fuMt7+1P2Ko5TABxHjjC2aCZ37jQ1tet+Ynv82wEXiOymoQnyAHW
         osJDSHRJQVh98/ho+ZzNpQfNawOxygOl+F+G5Z3fLdJpknT+utt6VlqNAdXxyJHZa8ev
         ROYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979334; x=1797584134;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SInNA4qCIvVVBEN3PMN6uRx7IcmwpMlMSSTqM5O5+Uc=;
        b=B1nD4yoKnpLcFT+EoU+cS9g3H6OCy+r1PPLg6G1p9OlzjR98sQ8un00X1tlWjayEMx
         3nixtYKYE7Q+ZKpZS8h8KQrp9pVWoH17f+0BUOmqkF0mNmnXIv4RAcuYiVKmGLK/s+iI
         7Ssky0SjR+d11Fng57Ly+fWsJ2CgLH0FI4kIoiB55yKpxcV0oNmtFliMF8bTxgLshyai
         Rqso1EaJnsnQwYEGzwZuNPVR2xLvR+UX3D+0DphizqFrzjU4HksELOhMPfzwzN9aA76u
         2XS9pZ9WTRa+3N+e7eZ00sE3UMmZ5Jq/eB7L5Bejdej/LOJj+spDIEpfRHgnYhzSsfSD
         ho6Q==
X-Forwarded-Encrypted: i=1; AL+hErHT13x9XgzAuLQcH5/KTSBzQtX6v5ZO0jX2rwHZw4fodE+56iPPSjGkChcLlR52qrfKmsiPYuy7B5VAffkzBBI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiXXQQ7fq3LDtuWXfVTeMsUJfvkWCbiBMFDT6MmdK7q+PxNYSj
	GvjNFG5l5skLBLnT7EY9aJpPqJmCxQtrvZV2xdjnS0Ml1hT+fYcZdePO
X-Gm-Gg: AZFdTZeWpDzdbcF2J+1D80Nw58xCtv5/EvI3RexabYhqU+2+xnP36uGeE4LbOkDkKUl
	5c50i8hdhryHr1PewrApEnGWGe40t82s2nyywi8YjhTkjKQqplF1RTzNxy25tNJtaVeiI5NdC78
	BED9+9UZm0YAQ2gHmR2+YyuDVRZVljaZSc5sZMr1bVNNuAF1NxIyX5hf+FoHGYENlDzVEIfVTt9
	F54NAdvpAm4DbmYpdalvw13cY1xPZxnmv+A1hpz92IbvnOs2nRKdtsG8gCkZWF6Lso4mCoowU63
	nK2wkO/03mj19/oEDaUbWUQ5ZhRmI7XMeiTJEk3rEt1NdQswllLq7LBwlIyS14T8kdfwXdn+x/q
	M78fT0icyZNtprRXIQD3tP/X6Pb5Pl7UOPKUyln2rcEsLDrfsTzO+DPzbQ5sxzheoxMY/x+EzPE
	X+BRDxtc5vlHxmxGvW1zVoKyOLNgO20vQMfsYDQxGFU/KM81yfg9GeFOyt2Z6SWieZR8jmFbdAf
	2Kv/GdTjnFCE9TDg4lqzukk51Jszk2o+/KHeoXEy+wtcg/HrI5SC1BnmKemyiz/sGNfkGQSnQ1X
	aKeNn8MTxCAdXtqJ9IY25sLDPiV7I0i6NkBmaCy6p3lN+gZfUo6wMUqTqinXpUm/Xz4uKn59q1F
	AyL5ey79CasnUv3tWHz+XrgV6NjPoHIl0E2Yid4kLbVSaMByc96Sm9K+xw8Ewm++8zUCNmla70C
	UNzGGvERZdkOc1KWmJKF4T
X-Received: by 2002:adf:e58e:0:b0:491:68e2:bf2f with SMTP id ffacd0b85a97d-4e33f8db98fmr2308993f8f.52.1796979333762;
        Fri, 11 Dec 2026 00:55:33 -0800 (PST)
Received: from ?IPV6:2a02:8428:af44:1001:261b:dc22:526a:ec63? (2a02-8428-af44-1001-261b-dc22-526a-ec63.rev.sfr.net. [2a02:8428:af44:1001:261b:dc22:526a:ec63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7af27sm3618168f8f.26.2026.12.11.00.55.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:55:32 -0800 (PST)
Message-ID: <793c8bd7-86f7-460b-a6ca-ccc6ff84fef9@gmail.com>
Date: Fri, 11 Dec 2026 09:55:31 +0100
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH BlueZ v1 0/2] Auto-accept pairing of coordinated set
 members
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 linux-bluetooth@vger.kernel.org
References: <20261210203423.3800647-1-luiz.dentz@gmail.com>
Content-Language: en-US
From: =?UTF-8?Q?Fr=C3=A9d=C3=A9ric_Danis?= <frederic.danis.oss@gmail.com>
In-Reply-To: <20261210203423.3800647-1-luiz.dentz@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Luiz,

On 10/12/2026 21:34, Luiz Augusto von Dentz wrote:
> From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
>
> Once a member of a coordinated set is paired the remaining members are
> connected and paired automatically. Since no Pair call is made for them,
> their Just Works confirmation currently goes to the agent, which has no
> knowledge of these devices.
>
> This adds [CSIS] AutoAcceptMembers, enabled by default, to accept Just
> Works pairing of devices whose RSI resolves to a set that already has a
> paired member. Numeric Comparison and passkey requests still go through
> the agent.
>
> The functional tests check the central does not call the agent while
> pairing a set, for both Secure Connections and legacy pairing, and that
> it does with AutoAcceptMembers disabled.
>
> Luiz Augusto von Dentz (2):
>    device: Add option to auto-accept pairing of set members
>    test: functional: add BAP set pairing agent tests
>
>   doc/functional-bap.rst      | 27 +++++++++++
>   src/btd.h                   |  1 +
>   src/device.c                | 10 +++--
>   src/main.c                  |  4 ++
>   src/main.conf               |  6 +++
>   src/set.c                   | 70 ++++++++++++++++++++++++-----
>   src/set.h                   |  1 +
>   test/functional/test_bap.py | 89 +++++++++++++++++++++++++++++++------
>   8 files changed, 181 insertions(+), 27 deletions(-)
>
I tested it with Intel and Mediatek controllers, Sony WF-1000XM5 and 
Samsung Galaxy Buds4 earbuds.
It works as expected.

Fred
