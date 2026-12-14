Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267148;
	b=q7HiIIXaLtWdMXOCWMepLRktVXrKR/dRWFO3wVsgZnF31BTkvNgvWvw26VzPoMoQc8As
	 8GC3vlsTVsUv/FEMZHZDAPgQcSE2qYNk1u7q4YLvkSX20GXVmt3ePvmEJWCDkuAR6FsML
	 /OhNHuGYjhxuUECukgb9RIyL4pMYAyjqTJBCnlA1Edf9lSTVNxUMBBy+z4XRBvEty1Jgh
	 p0ZH3hp0LXjwfGqWHlR1xH+TVFJmGpbf38MMHeV9Y3XZYikIwDnl14TZTH2rGso+c1nde
	 0p6o1GRx2Kno6LnxsOhfaPHvbpRQx2vGz7WAtUJk6o9ylquMYJEiKR3G8sIgYk6jEpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mmFT2MEZyECbse8lxt1znD/zCdoZL4K5Sh8jMQlG2Lk=;
	b=eITM3+7Ic+4M/iPGN0o+p+2DE/cBskdxuEMpuOIgHqd2A95lYGkuRJtsyBqwTPdfoUe8
	 jqeJX8OEZMwJeAtyja0yySaPyDG7jD6Dd33OG0YZFEv9DX7weCZKHn+MSI9s50qBuVhkW
	 la3krrLon8vn8t4n8SIsy6T0sDUWStUvYVfCsoE83xIh6nIiE1thLqrRlgpUKkbLG9/zz
	 hU6kDekdMss/xv+/PdOXqiZVF6MOhQiX83JLnTMGWsMcVI3PU1BsmNuaEA4VAtRGxtbs2
	 dwh1JZAj2A0j967ZjH6vWtNouQh3UcP1pSJBLMz2+y6INLoDFdHAuJk9U4eSOpKSJsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqYKJRIh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86588606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 16:52:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86588606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqYKJRIh
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b2d14968c9so30790867b3.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 08:52:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797267147; cv=none;
        d=google.com; s=arc-20260327;
        b=G1oykCJg6frXSHDtJxL4V1NvNTDteea6agyV5EXi4Zf4KmRIo52UByvD/ItyDqY82G
         gpr0TnxzE3J61cyh1mGG17y4WiCk2s0slZSb7/aDMIZ8BaAg8QRj7025gD5QQDGE6QvV
         heada78ezAYl51ddatODchj5iQ0u5RaslIj+drF5iEUl9RqsWxDbEVI5V9r1ehkfu+gl
         ZUsfxUC8AcuANujVRfgkwVucUd5L141iuIehwIQ4WrnaQjbHDkTehqEocKXxkl7NBi/a
         rgei1kFanq5fvlzEuIrfb+Lk0XXHaWo7CAc8UKRL49HgzLTec9IHs4Fm1hUwWkbY9iLm
         7aSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mmFT2MEZyECbse8lxt1znD/zCdoZL4K5Sh8jMQlG2Lk=;
        fh=Sz9RF1/6pzQDN+1VwIW4Ijwkczu3zlGuSB8AkDy/tmE=;
        b=Nkzg0WELY+CVDqOg18Eo9TNnoJS0rN3WGQ3KitQRfc20P9X5OQ254NmC6Xi390QT5z
         v8FebQnGXth6YYvP1SiiKdgJU4Df+gJdsYIhrjGVANHGAwOocQ3IPCZ5yrcHPGnBgZI6
         rMlxf4wph1QEMhQK16SyANkU01ma2igttyKmM9RB74pwaP+M7zGvuiNKCn/znu3S6i2E
         FFB5zAY74mECm7tcsFekH58let292fHo59Qynab0xToyJNDeBNFSG/jzwNPsd9EQlbr6
         /RVIKGdqDxRZrN+3VJrUMCfdrcaKxu2Mo33A9uAtvJAKXnwCsyLcmlxrZXoh+sxFSqvI
         PzDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267147; x=1797871947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mmFT2MEZyECbse8lxt1znD/zCdoZL4K5Sh8jMQlG2Lk=;
        b=uqYKJRIhtUPiqmhz7GqwSKbInhmOtHCzLSoE9qgyXnxllAUQhfpTRKjG9xnhVSjET0
         mMlZZ4jmAEsBo29L1Wph6jpkclWvE9+dF3XMQuSAM/WSXbqtKHhqm3tfQhC4HHfxf9Rq
         QR3AlteWti4ZJm4oKBnytVbY+/lyGNAaAKjq8B8U6MA6EN7aXShEskFvj7zSRRvUghpB
         PBlUbcNlonHD4i9vicnYebQYBqUfiTnmjd2T9RQz2y0dLvahm98ySk4ow+Pt6G07cxt0
         AGNkz3vyygUiMIONrBQsa6622tAYqU4HneOe3aYoLPLtMvXBCWjS4F+HpS4ehzpYLNP/
         QpHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267147; x=1797871947;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmFT2MEZyECbse8lxt1znD/zCdoZL4K5Sh8jMQlG2Lk=;
        b=0EMZAcqW/ReO+8se9g6RRfT2i9w4xN9K9UpVCfMffBLLa/5xtzi5wRk5ofWs0dIdxa
         Sd9Wenyj5bBXBiU0FsAYu61gLw+o0xfs9CaW3Lkga5Hq8Ob2sS5eIAY3rpG1fssf25ps
         qYytbe3Uc74NatATjWqhKJ/TEuY6zz/V7ydr9Y+KXYdr/IKsf9ApW9+yulqxOhAvp5cv
         ygIF8zMHustFHkfH1DeSskkXQTtX1AtCgalAnn11bn/yHsmivi3PRnKhXdjYWZT3wVG9
         cs5f5CnMiPLqP85WeV8+/9T1hF7OVe8K5PobEXB/AVtwrDXLcZBPOsmbYcaM2a1Z34ux
         U4Pw==
X-Gm-Message-State: AB4q+uEF4k4u6baNl8h6QJSdlOF03oZni8spL+Dxax9o432kxVZZc4R7
	JeOy6NttSM2hDFit+vDV7zQWurXu6CO/MZylOa4VWATEub4X7Z6lCbd4M3lZni2cf8AogJ6iz/P
	HalRsCSumPEirRXXnPoX29p+g2B4x7LWEEHGy
X-Gm-Gg: AZFdTZeRGygE/VLoIHCvsOqrlZjQfWVh36WpohrcEajLEK78mva4Ejc0aeFpHODhvUO
	L8mcvvbmO3K+FPYxHv6a+bgtDM3Os7k/uSwSQpQrHr6r+9NX17GkCE/p8KPRNAiDxq9X2sFFuwy
	R2YyxLEtdCWi1F75KrnDRX2rAwjgo1O6MziOJjY6vLtqv4YE3+g6CCBf2Dkpx/oF1JxRTtkkUUU
	KOXnLO1E+iAz3HhOFeDK60Pe3NGdBUyveCV7MYZuUx8/P7e6NRpoP9eZezYas3wNKIl456eKRR3
	rkYSm3n+9VfNSEak8pooJC3Y3bY3qQHUM5LYblaz3iiFgb5xBLKjd2JyYmogAJ4Jh1f/SiMGdEd
	3r7RBlil51wnciCkPH59VNdnIGQE//AmAhX3b7cpn80T6dnTqbHazaqlLDfY7PeI3IB+lOVlgxg
	BqFklquzMrK1uGOjy7potqAhnfRQqpUJluTwA9BsHe5xILa1+InkZWx8CLSAjpuIBskNQhQYCP2
	SLLHg==
X-Received: by 2002:a05:690c:660f:b0:8b3:5eaf:29fc with SMTP id
 00721157ae682-8b77756ff39mr27476637b3.27.1797267147444; Mon, 14 Dec 2026
 08:52:27 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211152520.12191-2-nolan@i2labs.ca> <6b1c329d.f7c117cf.1eefff.5d0b@mx.google.com>
In-Reply-To: <6b1c329d.f7c117cf.1eefff.5d0b@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 14 Dec 2026 11:52:15 -0500
X-Gm-Features: Aa3M54r5JUfqP7f8muLU9wwC0j_8mPG0jvxrhDm66zGGmbweED3ORyoqXh3-P-Y
Message-ID: <CABBYNZJKDkGj5P92NQhxjPR7KQhsWGL+m_yfeKmp8F0c9u7ouw@mail.gmail.com>
Subject: Re: Fix HID connections refused with "setup in progress"
To: linux-bluetooth@vger.kernel.org
Cc: nolan@i2labs.ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 11, 2026 at 12:28=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1240126/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.24 seconds
> GitLint                       PASS      0.90 seconds
> BuildEll                      PASS      16.15 seconds
> BluezMake                     PASS      238.37 seconds
> MakeCheck                     PASS      13.82 seconds
> MakeDistcheck                 PASS      122.18 seconds
> CheckValgrind                 PASS      290.59 seconds
> CheckSmatch                   PASS      241.98 seconds
> bluezmakeextell               PASS      79.31 seconds
> TestFunctional                FAIL      1112.67 seconds
> IncrementalBuild              PASS      245.05 seconds
> ScanBuild                     PASS      873.43 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts1=
2-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
>
>
> https://github.com/bluez/bluez/pull/3031

Copilot flagged a couple of problems with this:

https://github.com/bluez/bluez/pull/3031#pullrequestreview-6334805761

--=20
Luiz Augusto von Dentz
