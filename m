Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842273;
	b=aN6yyGrv6qlGWeCngeJbI9CwaUwb753z9d1T8oBpDDihHu4hwrzU3xO4ZXYIApowgpSC
	 aOHw47hCBsyObU8kRu00uTDhmkR8JZraIImaA+R6rpvxfsJQSHqq0xPjkvY01FWSSwhJV
	 Cr9t08UBDGWxvQah+TnZe3WHMfuyDtrHkcVSOuBEnAZUjDPv/wblZG6/m4cmKMJIW0E83
	 d3/3ZW9w3EAtQr09HFj2xHB/XUufO+qXaSlcOOp29/eePPuWu8NwfBRfYPysxPdluh4Bs
	 UvxJWoHMdHgtiSAyMjBLKbRnu0/LT9KJFOggYR5x2ut+QveEl4sCTBY5IeaCmayLJQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=UJ6JGCEfETG9HFhZsqARkLSKeoPFkOu+At7oasXXlQg=;
	b=GCmXJYh3i9G5sbYQ2UMongbZv6j4jIHhI3KYmmZELrmQs92m6W1NzRtkgZogoEsXiiUQ
	 pCugZiGuttoD6wO9MQeDTkV35cctIpWRpAge/UA7qM5TF4vl1hmifaxxT1q1PjE71nvoc
	 xGq87GSQ/6H6v6gZhMF63vr5OxtgJ0EI2QC92EbYoW+87w3zV2ooaZjqRQA4T1ok7SWPE
	 jkA8diM6JICsZ8DIn8Sd+nYa49C0Al2nrnyGFfm4lYz3yovpELY01bGeBrVB5NFonPLSv
	 RVrjMxHC05y1MAxhLp87CQiapnceYeWJuJW0zoX3Br2CHynlGmC/nW6sJO6O0xAwM7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsg8UMQO;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98054606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 18:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98054606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsg8UMQO
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86448194350so266682a34.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 10:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796842272; x=1797447072; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UJ6JGCEfETG9HFhZsqARkLSKeoPFkOu+At7oasXXlQg=;
        b=Tsg8UMQOLtBs3iwWIFZM8OAkJAQrku+hkJDAv9FIyoP4b4yeQuic6rcrk3lq0KvRYl
         817i38bnX1R9I5c0VTi5ZOKMHjzHIh3AJ1EWGLO/LveLWuteeM56LoQOHRjC3mTX81Gs
         ZHVZKXbBbAEBf1055VfxQ1XdTMeuGRhh98QNXTPDE3ug6bgrsEpe4Rpf0QrRuZIgUMAf
         ElYlUevKo0oNJALIqYGx/2ZDLwC757p8Qw0JfoVtpfSsG+StAve2qv0iqZRYr0Zj1fO7
         v0bG+YziboD3wo/nnVNVi7/2CJ3V9eD7Lp8sOlCvzXbhSrLdIGE0E6hjIrk1JE/t/6OB
         66tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842272; x=1797447072;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UJ6JGCEfETG9HFhZsqARkLSKeoPFkOu+At7oasXXlQg=;
        b=e5XxuBg0jlRafYTidKYPPhOn7mTg74WBe1Ny4xd0kQgICoKwkOyMDbn0gcyGn7jlqN
         XQgpIrHt/bgUdvYc7n07TklzhX7DUtEe3XsAVzgH1pre7bMcowq1DOiDLPf8oXaaSvXN
         8BoRtqi+gb8+TRhjswoDIXSg3236dEuRJZ+XLm54jWI80N+xXo4od/VgBf5jIXn+GcKP
         ufTPklUCm6VLhuFTL4tsdUbLADpQvDD9+X+WDC0F7OkMN24J1qt/p16osZXKeyOFKhIy
         AvYN+cq/9zNCuVAU5a9Lmq4BTpmyeIzPqD1to4uiPUtkoxkuLYZjbBkoJwf21dVrmyQz
         XPgQ==
X-Gm-Message-State: APuU4Z8MpQXgCp0v3sRjAe9coB1MZX7w96ZdRlZtogDj1wT9tmo8tqhX
	hsTUxIxRMwGHpwyZLdiLJUbCT9YqjZvbvFKR2IgWWLkvyrIN8KT4DB2cxj04JCCE
X-Gm-Gg: AZFdTZeUvUL/ILqOMyQzsv0vH3e0ILCzBTr3snfSTsjf0tGLDdGYmK1FNJjKYROleXV
	UCQ6IoA2/6HyJgEm6/4MagoQmFdeJr1+HJ0XDK5Ne/n2YXCTvvlzX8uyX/wMBj8Fgv0AwUYHlNl
	gYB9XFgguyU6R2KXjGR1EmClyIonNj1MCrM07TQVQljYTa6kH79+glsXe7JZmAnGkKDVOCEI7Tj
	2sGrPnPN/WyPgv/DYb13Ad7SeEbkZ8JQqg8gmcyN0UyiYuSil0+5YVOXhbwOAmjxtc0x5DqvIxO
	R1auQA3dVeT6hjkfZIXdrBW64Q9K5TpxNoNButf4iY5lTp49SipxpeYcbAV2ix19wccm4rXN9bk
	E6BEJn9zkY61C1ywFtKpZROznhFFVI1Fyc9bchkV6IRmfjLQP0Y/stoVJyD9OUukllvJwRbJ7UO
	H4nW/m5SAe7y0JTRobDLLVQeX6FZ2R9F0ovzq2KYRyny/wwaZTJ1w86ICtzaeX4rM8MhrEsuYzU
	gBwA4Xp/uCT1Q8zzIr83QSz/sSiEJTNgqRjUf9VSBexxwDOaPr7aMltoDk7a2s=
X-Received: by 2002:a05:6830:907:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-8643c116b24mr3832383a34.4.1796842272535;
        Wed, 09 Dec 2026 10:51:12 -0800 (PST)
Received: from [172.17.0.2] ([52.248.40.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55d5b2sm3266873a34.1.2026.12.09.10.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:51:12 -0800 (PST)
Message-ID: <6b19a320.494a2598.3b594.cb0a@mx.google.com>
Date: Wed, 09 Dec 2026 10:51:12 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3960466697260782557=="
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
Subject: RE: [BlueZ] iso-tester: Accept ETIMEDOUT for Connection Failed to be Established
In-Reply-To: <20261124083322.1032061-1-simon.mikuda@streamunlimited.com>
References: <20261124083322.1032061-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3960466697260782557==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] iso-tester: Accept ETIMEDOUT for Connection Failed to be Established
   Pull Request: https://github.com/bluez/bluez/pull/2893
   Created:      2026-11-24 10:37:38+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============3960466697260782557==--
