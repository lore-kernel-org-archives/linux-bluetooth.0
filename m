Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747989;
	b=fViJYfrzfkP8Lpgj+EtMRj+Wx2qNnf6RVDq97ahT7UBYhzo4kAgw33LTCr+lGXlX21r2
	 V20s6cBvPOXhRvcyKHcNR2Iy3YM9QwWYU046C09VYSc9gbxC8NkEIAJ+THxUOt5gdb3fT
	 v3w7jW0cMefbiQiUQK1JxqDGw5ozHnQ4bqr4D55k0PIkF/yQNvPBOz41Gah1CUOo044Xe
	 0AfCJLBz8d4ZSoY9O36XsEa0vtWbvSs9Gh5eO+DpsILHAD6Bcbxwn2BEUhwOtoKz/rr60
	 f+eAoOcGnjAiaYnrZlmX/HgUF471xW/S7AY5VjZTNz3nKEP/8Lx3o6zVyNXS0js1mlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
	b=z4PaMau4L1L6EgynxKE/orvDFBKqqjbn/yN8IwohKV9edbrrtysQQuf8mUmv4xzvSWZ/
	 K/0UH5IZZYMb7rx1JzmYM9JSmTUz37aKd+f7WVV+dHMpYJ8rNCoionthlHtAXQyuWt+ed
	 DaNrZxzGrH+Mqk9Di+29Rf9T5K1NfpksqNdaW7IrLviuRABDUXjjn7H2pSiBOc23hzvi0
	 Pg0rSa1odjqx9do/WHylTBzSpwk5xSPNy/XPn99jQiKeqic3uk+csImKxzpNn+ZEn/d2l
	 0wBWgEp18O8gz9sbM9kpqcVaImMKsEIaBaJI9dMID0oisflixcbDNtZMDl1GnHIqeYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8HILSPw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06613606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q8HILSPw
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-679a2b5fe87so2386d50.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:39:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747988; cv=none;
        d=google.com; s=arc-20260327;
        b=K1rz549ulL9mdkIla0Yz8XqITh46f9M1ydw+4ytthNWEJM9f+b9I0qWtfOOdQZBALR
         KwK4fvot07TZBVYhXZ6iKlbRynEBM/zgpW89d97LRcX0lM7mJlYB6YwfK1p5dvNPYgtc
         Oti/cSAyIl0aUaVcRWyKBqFLuNWvhoYMct+mfLECtEB1/a8SB1iphFNidxLXMKRFm5B7
         Cr/yhXnyS/5rdC+imdtaw+mQ3NAy2w+SOlyDCpTHss8XxRzO7DmtOkgYRu/sWL4YQo8N
         9tnmFuWE+r+lFvhg3CXYwGIQi7U6BBGna3NJhMFVQrRZ6Eu4jM2PGBG1N3GXOYXqkstE
         rAOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        fh=FsnbnslYGZuX0frXeOUf8mhdhezoEr7cQuSHQQW0Q5c=;
        b=hCMcxSwuaSj/7rNryQup7ZiHxB0Yf4AkFhltmJ8f/bi/o+18m+bjqxloBnTDh4tgL8
         RPsfjEj7UNswt28+G6pq2DwC5QcH7LHVc4OGww2WeCcikrEs53t29FH4JPSraGbJ2kDX
         X/1ijaW/e6UsW+sNf3EnqExZUJnMo5bm7mHUkpgPEgUG0uG9HlV8KGNzqkUAmdgMuV93
         n4xTV6bk4cerFHIICqjPZ0naEpjUp1OLajKhHR99Brg47mrozE9R73DVjJqYCJ9V9DXl
         8gfPSZl+mzQusUvV26/OK3QsK/WodSvL/Hbf/NDgM8C3dUqFi+ba26IQcw/HzBw2XDQ0
         WRUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747988; x=1797352788; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=Q8HILSPwuFQkIGrfnkZurPZzqaQ5Hlwhv6T3cC2x/zsfhjuWrX6FmRhT58siswFM9O
         EsOacMa3ZDlSYZkue/YSBfcjYEFoRoahrZ4MhRJ7HUErb2s9ql5arpIkQa2iqP9wALFG
         WI4hdaOI3E7h2kHx8ifgweFx/YlCYiYT8c4euk3QfYA3lloifss904/k6pakVvBHnpqw
         tbLc1mgSTQBDRYV/7RqIJS4hiGd/Ax+Ay5ap/wIgBjeo71Of8HQMAdKBPRm6twTNyHk9
         yZov59XWWPiGP7Fbddc7i+VQ/iwyhtyf41h0HzrOFZ8/GMxbDwMXEdavRM9RbLKyezuO
         H75w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747988; x=1797352788;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mSJUpVtCHr7vZUnKZmdo5zBYqQQyHXHdwXpdiv6xLFE=;
        b=pvIG1yGkepx2s/s/XDlDM5DM/FqLQUAmaLDvRBiB31Rglj4F4EPY06NNYfszC6ycf4
         4osCqBN7dJWjJF/BYVcCzRLoaAiney7VWUDB8jStZlmloJHCmCQ2lwCLMh55x6c7UX2M
         kgGS7VLu5jOF5hI3Ya247fmy9PhdiItlXoQtDnOlFPdZlzFDvwCiIjou0BmQQyQPEg+o
         nme3pNigczNdAfR5BvbRL5xEuzvxFpoUA6+pquJOa32pwT3Jt4Bi5mcMCeENEdok0hNm
         ZupzZ4RlVx27jiJHp1AIXxRuUKCmKIG56VEygi/c4BX0GZ42wKFXRnD74R9YGQdXZPZj
         3QDg==
X-Forwarded-Encrypted: i=1; AL+hErFqP3MDVxeYl8LfvRvA+kcgGqFmsPC+nE8lOKplOt3My+ull4lpThdmeCVXWJOXTKqmhF+pHy79qkFQsB1gyVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHc0gk1PLjTfl+PzE9q1P/Me8ydhCzlHzjMvyrMDt+OviLsqbca
	mUSCS5bZtf+WXbx3hqoYBDnZ7cTJ15CGcUtNuwX8zXtY36eZG35BIzXy0LV72i3HvSBkyMw/yq+
	hKKWU5mVpPgDGE50ndA4o3KAVaGRIFRI=
X-Gm-Gg: AZFdTZfTXNLzSr93TX5ZN1xZh4ChBramu5r6CtgQFC6Xk1NtMx/jiZuON2EkLCshtTD
	eyMrBl4imRR6MU3g+0O4ouI2rzFpV31NWXiVpwTc87fFmt8asy6qOyFWVVm+v2gPJfW09SoCjjD
	/x7/q9XCt+jx0Lr5nYdU5UtpgTWkk23xeO02PhhwV1Ho5j3mo7H+o7+UmIHZxljjCeJJ17i4KnC
	L0ZhHPozet/hQDIkbCl+9JPDTRcT2VzUmhtuv2i2BB9dP7FSVhibWMlaxsZ4/fsmHMgNRvThtnk
	pMegmuhN43I26vnlqGb4kZXB4vSlnM3gS9yjSvOd+CVHavsYRZreqrr2V9Dhl99EhqenEJ+OdTV
	q2aU3L+Z18o4L8K8MiXC/mqxqNNAb04Jxj3ziEw0LyqWii+LftnL8gCZ74/IkOW46LvRrCy5vN8
	LoQWOnlgKfkvyD2tgC6ikQR/3bGPF2nZC8uibyaUIQFeV7GWidF5RA83bH
X-Received: by 2002:a05:690e:c81:b0:67d:c37d:331e with SMTP id
 956f58d0204a3-67f724cb681mr5276219d50.119.1796747987892; Tue, 08 Dec 2026
 08:39:47 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208114537.148960-1-dev@deq.rocks> <CABBYNZKeaFbpbnMER7DhwRLEk3sAJ-7bME86JHPhtuZrEh19eQ@mail.gmail.com>
 <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
In-Reply-To: <AD0424DA-599B-4B64-9A8E-058CB009E37B@deq.rocks>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 8 Dec 2026 11:39:34 -0500
X-Gm-Features: Aa3M54oQHuKU0cLuGCMZFHMd-oBpSzqXXRDVd_g3iDof8lgiZfMehe3TjsdIRAA
Message-ID: <CABBYNZK_8iKesVQ5ZdxYigOKVLiL2yaRq2GeOL+P0n1vwka=kQ@mail.gmail.com>
Subject: Re: [PATCH v4 0/3] Bluetooth: hci_bcm4377: resume after ACPI S3 and ASPM
To: DeQ <dev@deq.rocks>
Cc: sven@kernel.org, marcel@holtmann.org, j@jannau.net, neal@gompa.dev, 
	asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Raymond Berger <ray.berger@archive.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Tue, Dec 8, 2026 at 11:28=E2=80=AFAM DeQ <dev@deq.rocks> wrote:
>
> > Sashiko flagged several problems with this set
>
> Hi Luiz,
>
> I am pretty sure we can ignore this mostly
> as Sachiko has no idea about the particularities
> of T2 Macs. Like hibernation will never work on these
> because of the T2 Bridge etc. Not sure about one
> or two things it points out though. Will
> check.

That is fair point, but you should address it with code comments so
nobody attempts to fix them later since sashiko will record them as
bugs if I merge without addressing them. Also, typically I only agree
to ignore low-severity issues; you must try to clear everything else
with Sashiko.

--=20
Luiz Augusto von Dentz
