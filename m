Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284063;
	b=s3tgu/UGLyMtG7e1P7mqOFr5EyWmOCy/kc+jYk3dt0g57ehGHNw4AtdgncUhVmwMhpO2
	 0nL7ss0yDbux9elNZYpLDlDM8fAs3RM7aNBau+YnB409zwsBSSUHsaLKezRyV5zDVg8/U
	 IJ8HU9tTq4y+7+OcqYsWlN76cMwnwzYDmyJaXWGCoxeTQn3I+WHfXKyxRK1AqSlidGK4D
	 IaiVttqwamrXDkSqJagqG+/b/Uts3S8kY+lA9w/J5GLzYpELHAvQ0H9+nprZ4BN79fS48
	 KGffCMeehjGTel9znRg4c3TK9hlb94qeVFqkglY0B6Z0pqxFXUCNinfA+0BitJDzw6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=z7jDAa7UNh3fDsRnKZ9v1jKRn6DpAq4MBZ0iv6tXMoc=;
	b=xJ0JrstwzRk/otLzX5ya88BTs63aQeLELFHieS426wclvEELeuOZEZL6cfm9jiS6p+ZK
	 D7rgmHylp7noGqWYJz7uTvy0SgLRbnMZuCSfN6CHOcjCiuQhnoCJ34Lrkrn8xUDzN94Rg
	 67N9VGYPwC1ca60RisWyZdEFzhYuNOjgdVmZUNeZwMDDZlRhbz9P0CtI2g/rzrCcuskPF
	 H+mIPiWO7jnZut1alafiU3J6RrDlD6ZQqInwl+eLPrCaq+Ib29gPrprLxXSejTxQuzgky
	 a+6DXjX1G32aaL3TCKwGiy4X/nEYiPsXQ2RXcs4eH0OBK5XGM+wkKX6zF2vi8K86YAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWmGOHqz;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64399606A69B
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 21:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64399606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWmGOHqz
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d2f3d65dso38836386d6.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 13:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284058; x=1797888858; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z7jDAa7UNh3fDsRnKZ9v1jKRn6DpAq4MBZ0iv6tXMoc=;
        b=YWmGOHqzivCueNdrTjzyr1YyWWE0PqDN1XUPvQXFEJmgxTz/q/IfHe7yZoHqBnvNGl
         BoizM90HENyWSuSWJdpJO03Cwjn1UZwRSdio4sp5n10L4TY8QWxulJVGszSVtTdnc3yu
         Q1Bo1JmFwJhcnBPWfIojvF0nPb5bMflE93iFatGDxmldn9hBnmtUp92YZBuiJvq8ihlU
         qloetLzZ1F57ek5XKD+VdjhfgELxkfmvB2j/4Kv0hi/uQM1rRVqCx2g8WEV9eVYI9dKy
         incgkEVDw+Hpy8kGJn77SPvYuKNcVUTkGez9GuuVE2x1tW7F/h9gSCid6D5RfjAFE76t
         tw9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284058; x=1797888858;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z7jDAa7UNh3fDsRnKZ9v1jKRn6DpAq4MBZ0iv6tXMoc=;
        b=E5bxU2N6RvDzr+sJdcAlbejeI+C+D9aJMzMKbdR8KzecJt984bLUcxZUrbNiuqa7/4
         E/gLJehZgroE8wmLROgtsLC6cLb9BFn67zKYYh3oq9pCvwOeEIb35JwhsRIy6y2HQXQm
         9AYAJzFUyqteVXaL6ebSlWqfauQzNQ2Svd04n1MggNd3drG7sIXU8RmTdzzUrSlUfvFV
         N5oyZGMgjs8nnze4Sdn6TmxdTtXFdoDJzpF/CvgdFhTV4QWMtOFWzZMgGwmXHnMi+CtF
         pdZDUx3EqP/gQquEamuqLoMfHB7q1HS1EbBOOCDO96ktiIyurcmAd5aHMFnOEsyjKnni
         0Svw==
X-Gm-Message-State: AB4q+uEDBfvvxo4L5VjSw66nDnr57Hme8cZVFDiX+3ZrkApi6oDWuW8b
	yrBpie5opPbVhl6KCISh2eglaUpzlNE34ZIYTeDioCEGB3jHFAhEBxZxO1x2/w==
X-Gm-Gg: AZFdTZeeGcI34lrJsxM9PvJKhvf/4Wcm0ilEvQJX8Ay2BNx1RajqtFGcgV5+07u+X9b
	vbVSpLN1P/3Zpt3CwboZfKqHowW1CvgiYCea8VSGYa9qFmEEDXpa2jE16N0r5e6KfdFzAE0lVkS
	De5mh+aWDIE2SU0BmjQz9CThVzyMUachg86lhwVbLe+5/UIK4QIck8sAxJz2ONLPKh+vih8j1X3
	SxPI1HBg0+J1oAJdYKgZvucgcFaQw10ncqXv834j4H4p9Tru3+R/gNW3SpN6xhu5BiVWRRGrDcK
	xSoT5Umxb3w1b2CdYRzdkretmdsAeTeeDkzU2UjDlnmKwODGf67+R2CDEEpM0IsTdmjrLBmklTa
	IBYp6UvAWMZbgkstU5jSZVj/8lofr3Lzz/n2eqafXOoVSUW0qWwfCfULYczhVzPzEtlRUUt4bD2
	ZLdaiiXv6OQqLdc3nmyvDEnKxqrvo3TxQ/Oc7k2vSN8RzE4yZ2Gi+/n62QS1kv99Bz4Ar3p8w/I
	y0OklDUsc7hSAQSdR989yANtRTJbe9uKvBtAdT4YpGyWYg595500zqfvbdsP4EO9Q==
X-Received: by 2002:a05:6214:529d:b0:921:dcec:e038 with SMTP id 6a1803df08f44-923fc1b7b7amr149490256d6.28.1797284058228;
        Mon, 14 Dec 2026 13:34:18 -0800 (PST)
Received: from [172.17.0.2] ([135.232.117.185])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924236036bfsm1279056d6.31.2026.12.14.13.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:34:17 -0800 (PST)
Message-ID: <6b2060d9.7d406e04.34fe6e.a8a9@mx.google.com>
Date: Mon, 14 Dec 2026 13:34:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4939771376288335430=="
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
To: linux-bluetooth@vger.kernel.org, frut3k7@gmail.com
Subject: RE: device: Add per-device bearer restrictions
In-Reply-To: <20261129063444.120414-2-frut3k7@gmail.com>
References: <20261129063444.120414-2-frut3k7@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4939771376288335430==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       device: Add per-device bearer restrictions
   Pull Request: https://github.com/bluez/bluez/pull/2944
   Created:      2026-11-29 10:43:26+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4939771376288335430==--
