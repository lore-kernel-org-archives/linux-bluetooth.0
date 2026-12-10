Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796935190;
	b=da14iGNQatBtMTKkKjfDbh/qHN8YUgeGxFSw+SLFVqarJuCYCxYc/8x4g/chY2haB8ig
	 3R1+mDVJzdHdIWb/zot63SxUvaYLN0p4sG5MfhCKO1VotOrPTygeNI2p3w7fy/e2VcQTe
	 4I7nc3DrCW+HdWPj8iI+4rvXJInUc8REZl9CQ/bwWZeimtMxTB70oJqq6ylyz1dL9SAiG
	 aqV+Wbf1GwIQ/RG/4Cc5VYR7i+JqdPEtBPUrH0tE8ERe5K1D0LcXxqnXZUeNJznjPJagc
	 zz7psS6Q1xWmRioV5W7BYCbbLmw6nput3SvLrIXA/pSV++y1i3pfi+rZ7LW3QwmUZZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
	b=2gX5BSe3aKjvNVqDgpZdnwk46tJUilX56YNQ18YBeMBTWMpQmZXuL6V+zsErgUk+Z2Fn
	 GiNJ/n5lcBnYgmSbP5GWb/AUXBRpd8XByQbYC94ZOGCldhYiUyS7FBiXHlRZbPD8VStZ5
	 ZuhrbXETDYNxeUdXVexi/HSFL3PPVKc3g8Ay3GOSPTnLUBvhjbccLmC7AwN0IW3TYaMup
	 jfXM3Rx6b9PTVyIW6axAhMwhdwvOlcEOdBhIo6SjBdlDXMK9oe8T7usWl1FKivmOR4Ep2
	 nTvBudtoxLbf+aLzQvWjh7x5jMhfcvTinM/YCtdvE2EJFyViXoNm+zTB3lcw57KGWvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaCMv+GF;
	arc=fail smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 011B7606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 011B7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaCMv+GF
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5c0d8a835so1829697b3.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:39:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796935189; cv=none;
        d=google.com; s=arc-20260327;
        b=Xlxk2TXHHt9xlxo0MGOx+WKYt8gUrckpsjyXIGeWVZ8bRsYsQijtnL2Q6LQ18SMWpa
         o5f95KyZztFDhuE0ICfiLje9RKpKeHs3c5KKoKK8NmrsAlzV+NAgvblpLfmm8+NVKs3Q
         89FMU2OEL9SKKWTdMptEKbQtGOsfaRd/thDkMHniMFvI5z40QwGauR2oC5ZTbMilq2Sg
         mOOa4nqO4qBgOtTfOnQGt6W3Av3rVrTpLUWc4/j2zSA0LgH6JqTFDABTG/HmX53/F5u7
         xV2YZ995g7+mTRGnKvHO2nnBR6zTVIE6VmJitkQ0HpDtFa5I4gPZpRGdy/gLtbeG1aRO
         XDVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        fh=gyG0lEjJNJo+p7zwVrvb1X4j/S5+IENAFuBaQW4Ychw=;
        b=p4ppj3eoJ9Og88/HjrafqxWo7kDTSaUb7F2xnzfjOguKxh6RhmS95G/hQg8yX6rO3T
         k5fHvVlZsQZT6FdVz+UqMKYzpBSzfx1VxGYJ7fvC2Lrq6Yh+lSBwqmVhMgkJtMFTS562
         3PIl31FVSItEXQyU0sfDpYDBR8cEhupvJH2I+iInQt7Ty0Wc0ocTDDrBxqrnaJ8+sPUc
         uGmtnlbIGyT6kOPh4S7zeB8gfx299OeGSrkfAKOedZhmOV2aLh4gxyw5keVgRmSrilf+
         6tEXs8Oe3pDEtwgclXsd39Y7h517xiako7Mcw4RbbgFGNReNgOjYI1/T/EfOkWTjE4qy
         0R2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935189; x=1797539989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        b=IaCMv+GFevbNpXZqo6kiIHtHPcC/sf4uEPf27HKoMmk53eign3UpYoLa57IeDo8ANv
         3Drm7cOAeTiNXm4wROdAM1bY0mc0/tLMmopY4aCOtzkdgLW4asnDPhDrrsWPUmYewIjC
         DFt+7Iub9Yabx7BDzMPqw4XI/awwXA1orumOf2JHYvYPAeng3Gm3YDLFqJamUiQBD4QM
         MgFZGycgZa9EW7rgz2gpnVRtYsNAXUYyGfNpSXvc8b0ANj6KT6pJVvVe91IXNppQrKnY
         k4SWJiJU/vwe3k4NJtVpyZS0dPLEO39TEAi9nET0r/Cpc7Rj0mrA+zWgdw/p7MjKeX2V
         TbYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935189; x=1797539989;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d4eZNja5fWso1gG38qzXJtjK2S3CumJJBq4jh+zZ+Qc=;
        b=RAI/0BXJlXhKEJaSNplArClsz/CaeuIWMz7DLzMPQNM6+0lPg6PcVL5smpr50haBc/
         ovp1rTLRvj9E6Og9ssjgEUbDUzhx/9NSFeoKFCBjXwlAnE4TJkIwBdnbN7MnE+yLuQys
         rxDk4zP0L+QsZJ1N8xIdtazkcm4+bojvEBk7jd6DP8IXR7kwhkotZi9wiYbxS1MTWjI1
         8VvVqAyjq0ZH5LM4JN8GV15aJKyajcKJ3WLG4uRudcgoMY/07fI3Nvbqa9xjuavMGCHH
         yKpbKPUCwzPDbtEfvGx9H3xrJ8JyR8R1d+732nVwvAQQKNXyD+V8f1D0TrmUCmkMn/0+
         kbZQ==
X-Forwarded-Encrypted: i=1; AL+hErFc230GwiW7eaVFu7ZKS5BR54Lr93Yy0c6vTrMI55+w8DABwwtG/iCgrl1xZcVIMZyb1oSZU2Wr4TDdIXqxhyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rgyVKcmvnAUVLilqU2fb35iun9cddWyXJs3OaQdlxEQOgtkX3
	OeG1pXc62Cdw5omVQKJb9MKnOdqytLRngt74Oceiir7Bz8ZIVQXXoiUzs2JlGTbBewvaMu3+0pa
	mtbVdeO+pSSrg4Z9l1DuX8WtOFGVnUJLCYIIodvM=
X-Gm-Gg: AZFdTZe/7zb0aquHcZYG9+5ho5EV226VxukqFjtgtWFxTxMKvLw9hVK/UNAJv1sFLoY
	SrE65sloiwHMK5nMzCVxYvTYyV81Q4YIDTd2+GZxgwUn57ToihzPqtOzVNW2vcyHnrI9sRxzIAs
	w60U8X4Si3zJALxsehVzDK9ue5dpQ4BNEDSZBSlzVzdDZXRu6r8F3cUGzGGUFpSYSolXzGisGkB
	ZvIW3LQVnb0eFRN9EsNIVK+h1zVx9MczBqajNbbulMS6pjnoYb2KIyH9XrPRpO6IjOfPi7MOOCC
	pZJNOu7HRPiVKqvtmpsM0wKOWvA5SbP7JkbA7jw9qZ7uXjyWUOhX/XGyjtbUd28B0dvCR+kFfIN
	qjT0b7PHBGmQ6Th0vT4tCXuNw6KCpMpJ3ibS3aAXqoPYIFkgik2VHaCfmLITl1SiIbekqiFFC2A
	8ubJ3JAO9RZxNKKRyzP5AFQ36Hz9DVBB/HEoGIjBIoraju1x4jWc2EnZ7Cm20=
X-Received: by 2002:a05:690c:fc1:b0:8b4:da4e:ef09 with SMTP id
 00721157ae682-8b75e9885famr2241837b3.1.1796935188962; Thu, 10 Dec 2026
 12:39:48 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203053310.7542-1-shindeswapnil028@gmail.com> <20261210200640.24861-1-shindeswapnil028@gmail.com>
In-Reply-To: <20261210200640.24861-1-shindeswapnil028@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 10 Dec 2026 15:39:36 -0500
X-Gm-Features: Aa3M54qoVxBus__5ZEKuRVxOa1F7s1dGT6_pajoLng4KCsk8oFjSankIKN6ranw
Message-ID: <CABBYNZJzvUqLMogz7h09AvHHWOapFY9LMXXqczyeG2Bgek52HA@mail.gmail.com>
Subject: Re: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
To: Swapnil Shinde <shindeswapnil028@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Thu, Dec 10, 2026 at 3:08=E2=80=AFPM Swapnil Shinde
<shindeswapnil028@gmail.com> wrote:
>
> Gentle ping on this v3 patch.
>
> Meanwhile, I tested the same change on Fedora (7.2.11) and after
> upgrading Omarchy to 7.3.6 on RTL8723DE (0bda:b009 / 10ec:d723);
> consecutive warm reboots recover consistently on both.
>
> Let me know if anything needs adjusting.

You didn't clear the sashiko review given to
https://patchwork.kernel.org/project/bluetooth/patch/20261203053310.7542-1-=
shindeswapnil028@gmail.com/:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203053310.7542-1-s=
hindeswapnil028%40gmail.com

--=20
Luiz Augusto von Dentz
