Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665847;
	b=g2rbrb6CPTyBd7SRcmNbMld5VlRQaA+HdC2rM6rrKmP0ry7bnWOK9adAnSEpEMQokugd
	 ajXrjJLkNAwJM8i8JXW+hInUogGWnJ33/5TzfdltBscKSF/EnbanLQrZt9KkR8ggpKjER
	 jO9l/R5BRXwS+SykX1ZEPHN5dy9G+n/M1nkTWYTCsGyzL6F5pieONVIyeo0vYNah2sWYp
	 huX8NOfyHy9CKFHT0n5wApJMeelInQ834PalFbfhZE3eN1LAyitdPjagnQSJxhkFSzYPv
	 32fdJoAQXCTXCLAH9EwBSQVCQY7NhbdCEUUWpg7WglB+bBIejUdUBYZbFLzj9JlwisA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
	b=D5K63LezntIxh0Emi+ySOR7T0pIzg54a1g9JyR3o1aglujFT+4GYeoeKYX1QifPT4HLw
	 IDeMM5w3GeST7a+2exHzeqmstTunlTKWcMt5pl6ugtLy4c+BOglmxpj54veCIIZID4wAV
	 +8NyRr3jdXtH6TNqZZHnHU2Ljt5RS/5XaUa+xDpMo1n+gP2V9UJZsXBGz8XpV52b1SO78
	 ENZ5nYQvM5mP8Dnnhw8imLNFV0ZzFfZUQmka5sj386duWT+0T4wUIDhZlxiSjc4lvFmgT
	 KHdBea6dBzGx4B6ine+Gcp5OVDZJEJ6PNgetNhcfNhrbeVL8wF8S3bEkKW2RkIrHmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D77C606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 07:37:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D77C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCiMNzmJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so20657405e9.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665846; x=1798270646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=PCiMNzmJLKDnAn4gMTVjxdGd1KimLh3o6L1JF5eIVbw6ULpycMwDM93p1DSarHGm/N
         1ysvX3PtTypYu+BlwiJi+b4GsnxZON7hedexUvIKzcZmuxCHfZ+b+JBMXMlmuEIxJVQZ
         ArzSL7QBNsrtpE9o71S5TlkEBIErNVfn3wi0GlrMxznlEyxHKsRAlv4+w6UNmRIasDsn
         aXZ+bGC9yHsFiUNnvZ0xwhJBjMmbfUF3AsUYjMc9mjCdpH4DdRpwh+DdL47fbCtJt/8Y
         N7lQQtJaZjLXwSoefGDUeBIAkRV+M+TtSYatqM1ON5xleCi/ndGrwZZQljdaisGCx7Dm
         ur6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665846; x=1798270646;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FAX5dYKeljy40XZHZG2TITgcroZa63ImP8t5wX62Ics=;
        b=QPocl3f0opWAuMywVgIgBz5xJZhCgXkhKEPQpw9FT9XdAQYM3asgeGCpPMxkcw0K6H
         1wS/zqe7vh+CCo+/K8c0MphHewV3ewsOMGUpQ7qwzrIg+yGvDSmq+SMeb0WDks+SP1GW
         Uiqmwm0pg1JSgHRq/i9CxjG8hexg/zLkiZi3L0Sa112737ZGP99utwo1AyjeVvTgLoLm
         uU6x5tsN6Bg2nvO+2xMi85SbGndKXysFsnu2Jy1S1pd5kfxCEE2+lxFKipT/IQlZkNU5
         K5uxGqZ9HKeRzmGjenXaZdL9JcP5xWXNXaJwf8Wt75os7dUc56c0RacOjlssAQaWEfbl
         N1Vw==
X-Gm-Message-State: AB4q+uHUXuNtUVmKcduLrrHP6GShF435jyGe35Eobxjs6bg2kz65DUDV
	D5R8mjkfk1+at7g7kKT+GHZrDkZ1TApTjOWUGP67Muz1G0LLmZzm5yUq
X-Gm-Gg: AZFdTZe0JnE1kDoJf9/dlYfNMQIkqpxLWvRMBjsijulpSUHJhaN4hAFfO2rJBj5LNcK
	8D/enYj9RBUzhbQPoyigODVL5P5rdzmiJ8XYxjfXK4VpPI45FIX14ZMVyRRxn+EyBidKUOD+KPm
	s+Bt9wBbUxQ7e5mKC0rSCq4ZD0AJ82cJgZqCenxLn8kGegMoXuBv8gZVIqT3SqaBVNqvK3k7qQW
	M6BIFcZ+nZEjtp69N3CrvIaFMzI7UGrYQjjXuoCp7Pl86M2t3d5GUnqTohmvac1emYJfFpk+3sj
	1XAtrqSAYsC757th9a4YYzrYg6o0QPUY3PxpoaRSESWMxrlwql4poTFVsW8If6PzAKjwb/nP9Rb
	sek6jJNjNMzMTv961vNz5QtJVYytPFzyggWrlfNw3npedgBuAZztt7HeSVtKLz17LU5DXUafRT6
	npEKBld1Gbx/yQdfUdqaDMnEffFxzhuGyEqNnst96iyoLHZj6buVh0mHzvx2Xj60IpKBauQnCas
	6SGekqSVR0ehZx4zrEj1ClUhXcw9eGB8rfWBJAgqjss3JQ1dUSbv19dpljxGtmEPN6bbeCeCw3l
	t61wxeLqs7ACSpEPYiLiBlxlLmRv9wCSC5+5lbz3lRj7gtjEMtAPtmj90PGdtgJAL1DQB54ybPW
	Rd1T2frY6Zxz/MSk6
X-Received: by 2002:a05:600d:82f1:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bdb28ca311mr9993945e9.25.1797665845596;
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
Received: from sagge.tailf1e5a2.ts.net ([2a01:4f8:1c19:6102::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm49335465e9.13.2026.12.18.23.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:37:25 -0800 (PST)
From: Christian Sagstetter <christian.sagstetter@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	oe-linux-nfc@lists.linux.dev,
	linux-hardening@vger.kernel.org
Subject: Re: [RFC net-next v2 0/5] net: Typed peek and pull of linear skb headers
Date: Sat, 19 Dec 2026 07:37:03 +0000
Message-ID: <20261219073703.2066053-1-christian.sagstetter@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
References: <20261218201927.1956829-1-christian.sagstetter@gmail.com> <CABBYNZKz5Y12O2TCSz0EfSTGV9qA0YixbpF+KGxNvL73GMvKeg@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resending to the lists in plain text. The original reply went to the
individual recipients with an HTML part that the lists rejected.

On Fri, Dec 18, 2026 at 03:56:48PM -0500, Luiz Augusto von Dentz wrote:
> Looks like there is already something similar sent as an RFC.

Thanks, Luiz. I found Jishnav's RFC [1]. Both series check
skb_headlen() in skb_pull_data() and convert the same ACL, SCO and
ISO receive handlers.

Jishnav, would you like to take the shared helpers and Bluetooth
changes forward? I can follow up with the NFC conversions once we
settle on the interface. Three of the four NCI handlers can use a
const pointer directly. The interface error handler also writes the
masked connection ID back into the packet.

Both test patches use alloc_skb_with_frags_test_tail() as context.
That function is missing from bluetooth-next. Moving my test after
the IP tunnel flag tests and registering it before
netmem_ref_test_page made my series apply to both trees.

[1] https://lore.kernel.org/netdev/20261218180609.52-1-deepspace185@gmail.com/

OpenAI Codex compared the series, checked patch application and
drafted this reply.
