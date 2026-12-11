Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006625;
	b=iJp40SUdq7V5XUIE1UkWihab0GWniWK8EeP8XYeWkhQ6CMQcKGK9Fv/5QMGwj3tJaAiq
	 9IFCjaQFAsJFVhVT3WYK2ZqJPv8g+e1ktNu1uX2NOPj9sik7YsfgLIZqlkSdIOiy2HZVE
	 pA1ox+kpsELNc/jt0ORUTTXbwQvg3EurJMBO9cBn/tYqHVZxPluX97WV1xSEMraKCyPkH
	 PA76YAxsbmXHHKK/rc/IBGvqDaf3YXoIZZ3KcqF0ZUknEK03Bf0XxBcbFJdzc6eS21mgX
	 hUOiMKXOMmGVf3mvWUSoe+ydFJ2xPWCN+XSHsQB4wBXZHHtcUu7ZE6eUq7DRFpgyyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=HEAgjbww0QbdG8OIFApxRCNvjTJCdaSEMIwAFqurNBQ=;
	b=LNFlZ9+Jd/Vqc+gf2cteSlWJ14Ei0uboTv3t/H3STdXzjxyhVoD8Lwc/igerOz9xRUiM
	 HSHhWZfWU9VfpH6VwYaEFrC1prqNn8jL4QtsBBiP+hxxUD5YEB7eg+gB7qTwyRsPUJn5H
	 wTcka0zNd+O24lUfObrzFBq3ja8l7aHF1RKlF6lDSZVCqfbSqBnM84aJPjNSsHL8QnZio
	 Ix91/6zycAEQMA5k28Vcpou1d8U+97zlP8GiKwVXYGUa/8q3hj7SW1x9K4fNNSPgO73VW
	 GxJ48ON7hc8mlpdKzLVz4npmZDbtemFlSPiim8DwCXxsnc5NK63c853eA9tCClPHltA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RA/nCTGf";
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11D3606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA/nCTGf
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e0e8bdd43so6118841cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006623; x=1797611423; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HEAgjbww0QbdG8OIFApxRCNvjTJCdaSEMIwAFqurNBQ=;
        b=RA/nCTGfzs/8QJmz7YXysi6GaTa2VrAqFPdNK937uoXosbOHuvCp4CagoQzzZIyhGM
         Th+eLewqyfb4p3NaTC/iQw0UT4y79SiUSwvubv6QfpJ0o16nFbEGFHwt2Ph3JrWGJJFo
         aa3KzsvK4LDGD4gVlhok7gGunCbKfaWdQcja/zz+Op0Oaen7juGL0EGHWR4bZlwA761X
         wMlCsn6eL1WRvsg4Yi6vE4YGRGdz1E9DEATzGIlUJM6SiF/QsZoFvbFqVQOEiV28S+RE
         pJQg2UzKLVDx3i4TmHzoR8cV5d8/9hy6jycTFJGhX6Nka5mzUJGjpK0q0r3BHgEl/j9Z
         xLMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006623; x=1797611423;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HEAgjbww0QbdG8OIFApxRCNvjTJCdaSEMIwAFqurNBQ=;
        b=qrMlUcSVaQhJ0K7po1NJGryuImNbSMvFdRh0ym0yg+0u9U8x+pBaOa4jJ9XDPNIJ/+
         nb9751CW7a9F1xZ8ftO7X1d/Vz7peUb869Qn1+bCi0EyAyKyg4R+dRyKkYdzs9OK/6dO
         oYcP8Q8DHaIjcFXAUM+g+SpFUbBn9Sz352BJwerVFOsHvQ6JstQdLIFU75rcoifCprT9
         RfrrFtf7q0RUFvlKOz2K717shgFiW7BRZVzziOqHaYSKhhc4We2oHgldjF2cdpC0I1Un
         ko9HWIYaszEvRpYjSiAWGhlhKe8cZW3z8ZNIEuxnbUY9gns7g2G3NnglakJm0hSrQDgf
         G9cw==
X-Gm-Message-State: APuU4Z+svKjDDrBIJjycMoslSx+jhiaPZPh1xHt6aZUTWUX1z96qBGge
	WtYhEJq3hYl98spCZ0a4Zc246ryvWkDyJfH6JC5rYX8UBtBZFPGr2X3ZtplBaL0y+VM=
X-Gm-Gg: AZFdTZeCwit5mJt/VIriHQ/41BYp8rK/TdL62IGc5XdAYUsy2nhSkYE383jKFq2vb6b
	A5VsHt7ISh2k9B8ZMgiPzMqxx8feRBDZ4R3AAUOScwYUfbmEwACQ89aCPWTC1UiqnaX9aDkRj9Z
	h6Vu21yjqT8yV8epaK1fR0B1KS3P0LjA8qNmEEIVGu5UExURFbvQk0kn8G78UEMzFtUFQhy1E62
	vkm6YO4VNY3zPkbqBiHFsWQe5yg/7jOYv5S5Mf3eOoPR7kpjg3wQFsw+74rBZcGf41/ap90Vcm/
	HWhEL4eX+KxHL+yH38+PqOl0/Ye1uHnBt3zkUC9aCP34WEdtzyD94YNPDiYLZzcjIuRTTaypNvN
	OiYEs4P+RiSuLgZlUjzXYRv/SMJJMnrQEoKTyPbrLF1mHJP5rccfdbKQYpyTqfJa5fc4MSdIkZD
	s24r20fVYM+Fz30P4D6cEKoSeJlyNUTPMfcBpjaVXHLSBb0tAh3IrikTpv9wt0K8eDJvT0iJf31
	fhZe6pWELktpB/KZ4qKllujwSN11phbVJUrjByqtgGnWvJTwMtL5IYSFXN80g==
X-Received: by 2002:a05:622a:1386:b0:55d:bb86:81a0 with SMTP id d75a77b69052e-55e99202f27mr50442131cf.68.1797006623276;
        Fri, 11 Dec 2026 08:30:23 -0800 (PST)
Received: from [172.17.0.2] ([57.151.88.24])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a770432sm20313801cf.15.2026.12.11.08.30.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:30:22 -0800 (PST)
Message-ID: <6b1c251e.25f1da37.3d6889.03af@mx.google.com>
Date: Fri, 11 Dec 2026 08:30:22 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2128159634724894455=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: tools/test-runner: Add arm64 host support
In-Reply-To: <20261125-tr_arm64-v2-1-4f02989f17ba@oss.qualcomm.com>
References: <20261125-tr_arm64-v2-1-4f02989f17ba@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2128159634724894455==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       tools/test-runner: Add arm64 host support
   Pull Request: https://github.com/bluez/bluez/pull/2930
   Created:      2026-11-26 04:31:33+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============2128159634724894455==--
