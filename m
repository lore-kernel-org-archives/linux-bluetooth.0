Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796938396;
	b=sWvTje9AK3x7LsYLTxiIcYAi7jo967UYpopCpTmu+L3BvemHU9n4QOP0UJncCAG1qKnG
	 cJxAHzsYIXHtGtfVVYJCLv/45AVPdO9DqrFJGCU4QKXyGUNhRxyPr4HTStVheb+moHZKa
	 JA+QtxGbiDc4lLgVE72uz/O8PQoj9dKLxis9GqAgFMKXo7di2DtChPiCYJjHsmka479X4
	 PnQXaR6qyTfO3kLjemFrxpZSZKKGaeugarqb8VQB4n40tWUsBeVWjtIl3nYaL1spRCVxR
	 5OM0jjIgRHZ6Yzm80HEyX23+6KqNIYM7NCBDgrMZ+je5BfQVbsNvoG7COsbbkaWU60Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
	b=C5xoJVRq9TA29V2HjqNSk9uj9O0onsGEVM6mGVbDJLC+sgi6SVgND5XN6SXZiXQT0o/C
	 pkZavc2kqA/0wNBogpcAml3w7XibcR8ylA2RXwk+1b504sA4vnKdVOt33RlPkU0RkBzLn
	 +0LZ1Tb31IDE11ZZ3yb5g+0GEtnJSwQ/bb15HA7GfFEm8I4x1YqAvjrDNDT+sE6RfQgiU
	 RHqjnz0Qq3LPnIGdxdnPRE9gZqOjjt0feo8VgN4T5zXleUzZauDVFP6GD+nF3W/xr/SYz
	 9yXwN/MdpTRwEhEtw5rvLTE1x4VCDlLgXEWcV8wL4zK4IYv7UL8uhVpWRSHHaLvMBKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svJRgbxJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E888A606A331
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E888A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=svJRgbxJ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67da69e7c31so266367d50.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:33:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796938395; cv=none;
        d=google.com; s=arc-20260327;
        b=j4GB2ABgP59+4Zg4HCuFUho8M7qQycKPbZU9w2NulIj52zDZV9RlRf64wSieP5DkEc
         Tzei/8+sKT8DtYlAbSvRFInoKfJWPorL0LH2vQYdR9/vEjp1tzXhybvG7x2fCbGeWKd3
         mEK+iF6sJFQIHxJwmxUlO76uF7y+B1EhXy/pBm7zkc9PQqsCZUygEptNvGaGbItaSWVE
         JgX1htPqM6jEeLSI7+K1Tkc0bot0EES21HGifNb4lF0Ou+h0QkBjzaYYtIhs2mYSQpKD
         JDMP5BXu4u5hhON/hn3PCC1Lm+g99yX8mU0IKOHFOSBY+gFIz4N7EvdEFQUg4mqlagg8
         dv8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        fh=sAgY5EE8/yBM88QZKT3vKX0JbsPd++apdLwt52jY894=;
        b=RJTQhjg+D9OnWX2sLb/mOCXDYEEvMQJOteKwSzdTuKEOToCsTrAwovvqanahFcX3jM
         Z5HWl4RBXd7S5056aNmNfbbvnhglpXCypqEMWGHMk2Ow+90rmjq5Sq7NRFtKYKducGJI
         iZaW8srwf1KJxq0kdQ2uLvGVNBW/SQlrorPxKlHxOJAP2/oypvAOZMpAfMxBDo9v8ZXr
         7Z4TKG6gwicBSof2mbH7WywQSqIAflMJXMRCFSjnFYcQgmnK+rZeZtSYGxZRQu+opmg6
         djHraDQkM2bp5EKYS4fJVeNK6Gl59FWZCuyj42IeKH8CofpVixoKkAycQOButF0yOSze
         Cebw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938395; x=1797543195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        b=svJRgbxJnlr2basQY64KSBfTxM7uIXaQbf9wiMLLNZ18vlldgW2horUYbVUnRQRNAE
         ABbCM/z5QYpZ9usz4XNpoIIyB0mO5KXjtXKpzjBd6imGzUykIH3dE/2O8ZWNcurEzwuC
         LOq5id6bmB23pIbVM/OtIQ3piIxJ8MHT2A1xUmSqMdt3Y4WDC4x6wxfTXAu1YVLd39Lh
         LnptYL1pq5umeDyR+qIX7D3g7V9qvJatYvzE3RNlJHj+dfOKxeTqsz3Qa0keZOu87a+u
         AUr5dtocYhfOB/nfwy4GKITByq2AB5juI+lzMHFdzz6EQWV2kMW7bvM4Jl5cl5M8gXPr
         hPtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938395; x=1797543195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4F3T9/bTFuTQt40wXxvbANxcXhST2kzCLNKG6icE7Q=;
        b=z6grNGjTgVrZSYvmswxT8iJUMwBN4suMjMXoJSbswd1f8JlUx6bKxDGFcHU+T52uXO
         OWBx0EAbAGrSb5uVBWUboD7o3dvNhjkL1k98BgjVYbmYMCi1B+I8zE8hWt+m7/3N4Pox
         cqKCCF5oahStUUvNfjjBbqonyinopnqUi4omohfpHcPzmQfrc0P9usacQOpVJAkVFYuA
         Ke8pwIBnPWnPfJDomtnILDlrVB8msKM9CC47QqYUsgK3BHSj2nA3zLE4rXQe1WvSMdHg
         DX2VeGfqNOR22xSvfR9OVizV7ViBz6W9usxcr3TRvR9cFFxvwxxDOZ3Sb4caI9OO+CsW
         oD1A==
X-Forwarded-Encrypted: i=1; AL+hErF4GCbFg9UEyNRt7jYsU5rBhD7WB5fFaZGFjZgZp5rSio1EkBIyhAb/UOA9nHnY3iGTUtCnUPBMs187/X8grlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9n2q9USu7dTjWIw8PXVQuYIYG6M6zElWxnDDhM2IbrmEQe0WLe
	tfP8UegCHAEXKQ9hsEwjf4EFl16yO3fltWDp52pmBe2QRg2mrFlI7zcTXyxfEpXgFaq+Dym0VcS
	9v726gEX47mtitWqOG3Q59E1AT+NJqVU=
X-Gm-Gg: AZFdTZclte5y5pqfm7O7/xZbz/gJHJ3GJakIPVbo2poYZeqyRhLlYNAaK6stXn+md2L
	XA7Pi79xa3zRfOYkmLUBgwj4l0ODWYnUStN24MKwz3ozI/56P0l2PbC1gZTxKWcXf+EJn6hF/6V
	kcGYfprTyEpYPsLiIkA5HvQ4Id5OhpR9wT7+HOY4HLuJm3UCUFXXmfWDr94ROZEN47fQL+4iS1e
	dYsbQzJ5V99bXbsrSG1ZC8ib2fRwCSRXqGmzNLoiKvVz3YluHo7UL46+2WAYlkKyZjZ5MppCw6H
	OBkFaqkh7RHx19vu7UPu2cc/WV+UpAa1P8WBuShJCJeWwdNXY5i4gma96umZ8iLddC2JMAO/TMi
	0aAtYJrzS/AVqDBaY0paShXBCDW0gkyNS6xYb+OexStDSWIdXE6NykxmVAcb1G8jYyYBBEeryxI
	XFaoGGEyybFViGWf12Fp2ZiZEivd0uocfPcUxGto1v5xDU7eYzdkZ0fD/057qNegFYtSdMhnVlV
	0ys+qzU
X-Received: by 2002:a05:690e:190d:b0:67d:c7c7:f8f3 with SMTP id
 956f58d0204a3-680500a92c7mr493289d50.40.1796938394719; Thu, 10 Dec 2026
 13:33:14 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-le-conn-ce-len-v2-1-a15b9d02a44d@gmail.com>
 <I48gB0l0f3C0sd860r6CG0Siis5V0ZszVOUg4q0znwtbR7Pk-Buz9jPBGdQOhmwd4mZIQYupHO1CaQ-bhusVilz14kLx449Q7gbIQSwVMAA=@proton.me>
 <82b4b3d1a0654f0443d416ca61d479408db8af98.camel@gmail.com>
 <CABBYNZJo7F=SzTMs+fpXVsHmwNksHbM8MtvO82wZJNG-VBVGSQ@mail.gmail.com> <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
In-Reply-To: <a77fac79ebc2f48053d3863699f09d86cc30b9c9.camel@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 16:33:02 -0500
X-Gm-Features: Aa3M54pQ-Mt9k5qoi-cLBXJJRtMvqZG4ECJuBlUOYMi4F0ppx241b1_rXVPXFqo
Message-ID: <CABBYNZKqei4JQsp209L_MgqngrL1oNdSXEtwVQeWT0p1Vn=XJg@mail.gmail.com>
Subject: Re: [PATCH RFC v2] Bluetooth: Add a default CE length for LE
 connection parameters
To: Andrea Mastellone <artu72@gmail.com>
Cc: cochcoder <cochcoder@proton.me>, Marcel Holtmann <marcel@holtmann.org>, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrea,

On Thu, Dec 10, 2026 at 4:22=E2=80=AFPM Andrea Mastellone <artu72@gmail.com=
> wrote:
>
> Hi Luiz,
>
> On Thu, 2026-12-10 at 15:52 -0500, Luiz Augusto von Dentz wrote:
> > I'm trying to grasp what setting the CE Length means, but without the
> > controller scheduler's picture, I think this will be a trial and
> error
> > to figure out what works best with one set of devices. Then, someone
> > changes either the controller or the device and we are back to square
> > one, so we probably need to find some way to measure what would be
> the
> > optiomal CE_Length given the link conditions.
>
> For ASHA, at least, I don't think it has to be trial and error, because
> the traffic per connection event is fixed by the profile:
>
> - Each link carries one audio SDU per 20 ms interval. The 167-byte ACL
>   packet goes out as one LL PDU. With MIC and CRC, plus the
>   peripheral's reply (empty, or with credits), one exchange takes about
>   1.7-2.0 ms on LE 1M and about 1 ms on LE 2M. That is the lower bound
>   for a CE length that carries one packet per event. The 3.75 ms I used
>   also leaves room for one retransmission on 1M.
>
> - Both links of a binaural set must be served in every interval, so the
>   CE lengths of the set should add up to no more than the interval: at
>   most 10 ms each for two links at 20 ms. Android's 7.5 ms fits.

Yeah, and then the user has another peripheral like a mouse/keyboard
and this just breaks into pieces.

> So the profile can compute a sensible value from the interval, the PHY,
> the data length and the number of links in the set. A per-peer setting
> from userspace, as in Kyle's series, allows exactly that. A controller
> that ignores the hint is no worse off than with today's 0.
>
> The effect is also measurable from the host. With two links at the same
> interval, the per-link rate of Number of Completed Packets shows when
> the controller puts their events on top of each other: about 25/s
> instead of 50/s here with CE length 0. My userspace tool already uses
> that to detect the collision and re-send the update.
>
> When I test Kyle's v5, I can measure 0, 3.75 and 7.5 ms on the AX210.
> Kyle's MediaTek controller would give a second data point.
>
> Thanks,
>
> Andrea



--=20
Luiz Augusto von Dentz
