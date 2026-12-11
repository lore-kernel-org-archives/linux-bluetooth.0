Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006214;
	b=LzBzzFa1kZr5rXc3w2XPk4qCMfhRHGthD61AhRSJbHTe0pCpY9uyygbuQFelhiQeBjJG
	 q7YhZKYLf2kiOu8ZGIm4MF3+cfvu9jqDJ8DK6XLvZTLRtiFFjjeOL1DHY7omg0+abviRH
	 Q+h04fOqDg61Xd+Brzk4D3wIWZoTpzrm91CMrQcqa+D/dZrzH2omRVDC2ZCmSUkvhpXVE
	 nbVQlDRjParORHh79LzdAd10lzgAHyVxIZY4J56xHuoFczceEoSRAfHFZt9zdPLmXNphz
	 BtO1fQiyfX5OSdasF6liQO1KrZAz8BUjpMeCIMHhqK1bzKUqY9um0aH66aL/RI97DXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2X2LGJzVne+bWpn04J0CVxLCWbxwEbYxABgcsRlXVn0=;
	b=0huoAAPVLB0hwZDCtKjLb4UPB4tcP/AEFgBJMg1UNCI2ZlgeUWQ30SJbg4dA2qpwnc4P
	 bf27QONGNC5inoyJM9DGGozzoo0OFNBPwyKuGNq6QkPaOfu5biT7nWJuMXkJ/JbzWVYIu
	 SiU5hJraW80V30Rk8p7okWrYrMrpOyVul46AlZIPb6rX4JEWDj4oRdSJjf0Ey0I5JOdzq
	 CY7vDvrmKyuDBnCMBryyAZQynyUkPaEdTp24bLqXQhghpVH5mQoM3cc0wDM8azTKCUdub
	 5P5u6tg7/ctng1Milso2hWHPm6+yDfM2lp1NWuac5ZLsPoJFpqLpoS0et98gZkre2Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3CwH2Mj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C45606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N3CwH2Mj
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b503e2a87bso10774627b3.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:23:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006212; cv=none;
        d=google.com; s=arc-20260327;
        b=fc+djDXnkNcHEwDnNFlVib9F7pTCNAM7W4EuQYlIAdUSGwiAG5SdvgdpFIlkMw63t3
         DZNxJctM27ZDCSl9nxb7v402dlyj+3c3x2LEuVNyWcvKmz0D/Kfhl1CCQHpepK8qRkRV
         jyPohQkI59iWGo3KOd+DrdsIGa9D9CNn1NmPIk9l1nK1KnryAc6AcIGr/8EybPakonNc
         hXjuaMk+3dVNvjytJGMrcHD/PPszwtoEFVkXVFE0X829K7Qw2BXTyvWqpkF1hpYvPR+N
         g/Z0leAludkOFAzZBzL9t7j6fuXNOkG1OaRwCAm8lscrYkwvGIupyouCI1JUZ4DCdyTm
         Ha5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2X2LGJzVne+bWpn04J0CVxLCWbxwEbYxABgcsRlXVn0=;
        fh=6Ejz2qDC1kzAz/SGTrdN+HkwL3203PQPsV+Bv5fThMU=;
        b=jpMrB5gtwuSpYwp/GgT6DuhHsWBkxTJUQekE2ajE5oqK+EcU4DApKaKtVeT8q8X26t
         e1J9v9VCzE0/J7i4A+UfkFllhH29rBsDUjSLbej119ApKNYJBgrbWt/SKge4iC33mdAA
         BHCQA/w6saEiNRfknFdgcvLPEoXNskVagwjKBOVWS70xaN532fGh+Ra6ASEFmxwF6JJd
         neKNXByyfTqwftYNOIkPfPGJEm3iM1IAFiNrsIf+JeavQeSA42nX6NAbL2c4+7A85DNN
         uPmWZkx6wE2IjzNn0ZY8QlOz8aIE3WnlNJ/UrvDDPefv/JAByHyUWIiUeby1Sv6J+Z/M
         w7rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006212; x=1797611012; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2X2LGJzVne+bWpn04J0CVxLCWbxwEbYxABgcsRlXVn0=;
        b=N3CwH2Mj5G9GtT6Mv6bL9pSao6h1OrI8VB7fGWa8LPrM6idTn/CouqhI2IIcCdZNSd
         Y+3u4gZEPv0rEhn1IKKH/GaoHwr1mBzvnyhzGYFW4XzFDTnBuxM8vDRJb5/fd431lzYl
         +vg/MtRvUJJy8+4cMx8s6O0SM4rdDbOlMaSf0JzWuIcKsUBQC7ggF5mn6j9OqkyhpmlT
         gbRAqIUHWv2iDmZxhtGfPvwEeRhb+to+lsVQHJt4Yn5aQtKPyWsTjlTlrvk31eMhaXwi
         DXgTvs9m96nUDnbYapbVKj6VJ/SjEBy3e4k8wDjbdLuwfvuHl0T8hepdVZRSf8kQJ0VZ
         NLFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006212; x=1797611012;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2X2LGJzVne+bWpn04J0CVxLCWbxwEbYxABgcsRlXVn0=;
        b=u1WhYTnUg8FfqSx9W+d0jN/nJKWlIcMgmmkxG2tl5YRUuXP+SpY0OCs7tUP2eVHBo0
         iRSXN10x5fdNtJIIDkihmnqnDZouRMMQjbj7TpNWFProLdbiHfPjQj3p7E/50M3uvhNF
         rgJjbAGmJYI7nCanhQFtmiOHcs3u+gFtZ7JI1F0InohOkVZi2E1BAvMy1b4xpIgArCrq
         DdPiK8+3hTJO0FWIvtS4I1ZkLnuuHlpcHNq6f2kAkjF4fDmv8u+6gXsUv5egH36mhEGU
         ikJaiwy8TRJyUU5cGQDCohq1WFHx0x5zaqYzl9x2e6Bnqm3JRu/qUVtYeBjKqnjQBQGB
         ut/A==
X-Gm-Message-State: AB4q+uE0Pw2FEnQB8SzhO6iI+5iGsxGUCQwy8iOy6jaN0+Ch637XlPbe
	9zkLOxssEiVA//PHY08QOlooBRPu3Ubo0wtV+KylUoUIMkML+atdIphMBLCKwbVCOs0Cfj/+dyK
	yADYZeB6j96qeo+PGZeQHqIPsyq7pDjm6ANzM1Fc=
X-Gm-Gg: AZFdTZfE16mkOaG77omqEzFPno8B8t+zHFThsVmjcaobqT0dfmEr8YByCbLo0Q93pdo
	oYI4etZRbkDOBMMXzwVf4iluYLPfYH98831dM3Dfcg1yRcj0mr24kEhBdUfsUggbNRkctGGcGl7
	TD0/QAQTTpGG/1QDXcjVYqkuLWlbp7E5sV755Wv8nW0lO8L9j0mo0ZEAs2/y3uJazHJzz3FyGak
	UcT9erIuvTGU8+WgJ0ScHyeZ48izQMXJoS66L7UyJUp/pNIxiLdBvmx2dX3m0nDv2QhcrNL0MgC
	56Oa0nUu0z0ou/Op6MbHj5ACaXxvkIEyxm4eVM8r1rG5nf8AJ2zNiGRqIwLeLlWNnFcUuFpT+Un
	uq5NVEtNTTegXS5td4HJKUlq6KQLlaUsTRIe6izRIXvKUFQq1ySKGnZMm9OTqClJTAsGtdAFWLv
	IkWvPALkbD97Kz//bcs02pEgKmYyI5i2yRHeEaV3AP40ASDRfGjrrh6+R2mug=
X-Received: by 2002:a05:690c:93:b0:8b7:4e43:fdf8 with SMTP id
 00721157ae682-8b75eab5f68mr22159927b3.35.1797006212632; Fri, 11 Dec 2026
 08:23:32 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210093036.2403214-2-frederic.danis@collabora.com> <6b1b5bfc.c2509344.19377d.c075@mx.google.com>
In-Reply-To: <6b1b5bfc.c2509344.19377d.c075@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Fri, 11 Dec 2026 11:23:20 -0500
X-Gm-Features: Aa3M54qAStUa--6Sme6TLkhsWIZynASASuONuYhJ7lHItSQ5VgoTTrf3Trda1II
Message-ID: <CABBYNZKmFNSFUFHjC=fOgkups6qZiP5B78x4UJakcyvZ9JtNNw@mail.gmail.com>
Subject: Re: client/btpclient: Security Level reporting
To: linux-bluetooth@vger.kernel.org
Cc: frederic.danis@collabora.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Frederic,

On Thu, Dec 10, 2026 at 9:12=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1238070/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.27 seconds
> GitLint                       PASS      0.91 seconds
> BuildEll                      PASS      17.00 seconds
> BluezMake                     PASS      234.83 seconds
> MakeCheck                     PASS      13.94 seconds
> MakeDistcheck                 PASS      120.82 seconds
> CheckValgrind                 PASS      296.28 seconds
> CheckSmatch                   PASS      243.27 seconds
> bluezmakeextell               PASS      79.35 seconds
> TestFunctional                PASS      1053.77 seconds
> IncrementalBuild              PASS      253.42 seconds
> ScanBuild                     PASS      878.10 seconds
>
>
>
> https://github.com/bluez/bluez/pull/3019
>
> ---
> Regards,
> Linux Bluetooth

Copilot flagged 1 more problem:

https://github.com/bluez/bluez/pull/3019#pullrequestreview-6301706931

--=20
Luiz Augusto von Dentz
