Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889504;
	b=zAecYKZzkyyZwYf2NjFoiLTFYdw9lq0vwGmb6Nkz344JzZQLInLdjSM3yzUcu41sVQCA
	 CZOyoWSpoCt5qlPdBVuQl4Y9ZwuNpydOIP/VrXNqBEdYyb+l7Kcgq8OvOcqSiR5iTF8Ft
	 SxF+P90d9+JINyo/ERMg4sQXSSqDwc20OrApin331qzdpL+CJrC6TW0Vs1+HZ8ihwRxFV
	 anlnxZVb7aOu2rqrXdh7LBbJPudJozol0hAKpIrmO7wUTmlmHMCedYtW4rZjZF6QpBfcW
	 sN5qQEDXRgefqVUve57e7+RV6j68BXQjY9IBWVsh8E5KYguRja7IIxCMpwjV6Ya1HTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lcgwgayb6KcFdzJ5XM1gD7BIqw0H58gXuWAoPDIpgxs=;
	b=kdlFI1b1eMK0IMKOzPZRqtCxRxwIE5+zS5U45DjtwfWGwHKanHxIs0ivxM4WJVbQ9Puq
	 +gCN+RAOOIVG4PIeY/xWzJvucBcejZatOMfrH+gXUdMvPmXsj62OxH+lXAcII5WdhAa07
	 wrt2xVUdIeiv5HO40sS6QMaaCED236dsiRe/E5RA0DkM23GBjgLra5TcTxX/MtIwjTrbx
	 gLu6hO9YLyMiWoJDcC/WkfLvxaCZKvrU3ahVzwDU8xEOSUj9DjrQkG9Rh3WFq2CY7y8/9
	 FS9cmzQcW/MVEv+eoKwH4WdbZ/DDC1gm9FsVohefOzmM6PqWG/UDJZkIihKbkcpkWFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EWyFOOA/";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92809606A339
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 07:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92809606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EWyFOOA/
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso1233854a91.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 23:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796889504; x=1797494304; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcgwgayb6KcFdzJ5XM1gD7BIqw0H58gXuWAoPDIpgxs=;
        b=EWyFOOA/rp4BHa+5wUUlgfkKlRmUtFy7+dHGi+GlkN5j9gB0KXi4rqQyXjV/MRmdji
         Y5kGq3WvldsQJXji/fMEQlfto8nIoVW2K+8FIWD0gjan/l2pknX1FYg/qOM+dk7KVC8V
         WsXR1i00qwLbBXgAL0erRc7FVlwJot9xldHSiVUHknSxNhOAQMWJeylvmFZeAiPXzvuQ
         rGBatrtEpCiUIXkGozXoHn0JyFzrUAro2iVrza3a34gUaFSxXXpQUOpeMvSIfWDvAGp6
         HUShngeEWU4Si7WPtiYFYB8CPTo365oNjE04XKnVs8gKfdmD+3G/AzOosUv8Rr2EDdRy
         e6QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889504; x=1797494304;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcgwgayb6KcFdzJ5XM1gD7BIqw0H58gXuWAoPDIpgxs=;
        b=OQoTFoRC18vGt7ZAFAEbThtUX7PrSoxLfJWrNpZ3lyGXuKxt5KstlUunqyhN5NqLyr
         E/Gd3XSx9bVXzyIB1wl+AW1dK6Ol4hyiFY/+20+TmxAHMgWGcjhusIjtyBE58CTkwmEY
         AXFkCddXaaDCo5bdbrN6ZPTd+PvgmqafXii/pc8kNzDTTA+7SSAcxwEal30plaEUlBii
         GhbpiEA60ZNMHx+jaZELTDQZqyoQ/Zd2S0hjW3GMSAV0gbOTZXFxR4B3M3ipH1Sq9MFb
         HhZ6nG5RYm6B1e/QGvF3/g7oYPiyhUhnar4pUkKmUqCp5Za2mzqQ7888TFdi7oJba2ps
         c5AA==
X-Gm-Message-State: AB4q+uGG3J3WGblEdLNrx0TNJldPSW59KJ/m7Rc82SQyBRcuthW//P80
	5j0uxWmWpGHoHAAhFqgK1ihJ4u3F+l5Mt9V3vjAfr4rjLsJV0MD7pnDPvYcUvw==
X-Gm-Gg: AZFdTZcqKKJOZNMGDC4vSxwbohXwfvLk+TuYZnYXoxYGq3KtN/euSWu3ArMQ3bccazI
	EMd3lOa2bMdsc3Jw0lSFTBj53sqIeWxPdRkFgcIsRVud98LjIPTcWDh6cdsJzLt10YWaqqhXRP2
	m9fSt9OaNAq75naqIiblbYb2iF2gPY/zTLMdA8qoNN9sXwIe6YrL4zw1XPJbyZgThPmEZJo3Vyy
	84pHVAODO1kV0AdnCy3aNh+pdfLt7i+4IXH1fjTsHoSz+hnW2S+mU+2Lnw/egTz11pXjL0jTtcr
	wbGpuUVT0BTXa2anZNsB/YavuIv594dc8xq4qJ/aIbeIJuFov6gtS+bfGL3mXVRxEpzgF/AGHtc
	MijCjrtxulVaCuOuMO8w3cvP9w9YIy6iTIRjXGGMnhouUROfmCQ3UML2NjB0n0ZbstOPHdCgKUo
	nfxAd0YH5oeE5q+pIru3B7vrnd5nnymoHFwIq5nqBf9TNCe8TFMzjzZKRmUuhyc2CvrvBgqG+Qj
	e1WdtQxNYsV/Ww5YXRUpEehImc+Lz+e/aJfAFHegji/OuvZv8kq8EG0ZNObczuv0YlnMRQCzCGd
	uB/+7biI/g==
X-Received: by 2002:a17:90a:e7c1:b0:3ab:4f1:4f76 with SMTP id 98e67ed59e1d1-3b86f5037dfmr6011871a91.24.1796889503975;
        Wed, 09 Dec 2026 23:58:23 -0800 (PST)
Received: from [172.17.0.2] ([20.109.162.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc579193sm3335083b3a.43.2026.12.09.23.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:58:23 -0800 (PST)
Message-ID: <6b1a5b9f.675075eb.64dba.a890@mx.google.com>
Date: Wed, 09 Dec 2026 23:58:23 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4491718187039770375=="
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
Subject: RE: [BlueZ] advertising: Allow ServiceData with no data
In-Reply-To: <20261124133148.3959415-1-simon.mikuda@streamunlimited.com>
References: <20261124133148.3959415-1-simon.mikuda@streamunlimited.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4491718187039770375==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ] advertising: Allow ServiceData with no data
   Pull Request: https://github.com/bluez/bluez/pull/2903
   Created:      2026-11-24 19:54:24+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============4491718187039770375==--
