Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798569781;
	b=bPQQXzoOmFIacNmg3spzq9W583NgM4dbRGOcGfadARcoqp7naysGcZiyV3vCgEKQiDiE
	 GaTkGbKOW/sx/9LAEFoiMubWRfSo5TbrsBXnnBEnQ+ThrJaL4jLsDG5FdFGNVqI1avPIN
	 MQiM++a/YwgxIsUvPCjM5yjh3wDAk/3ISV5RvCuLAn3kUeHWk8Cq4+BTzRwsfpaJr6Ppl
	 kapHbak9lBvVKTK55JzogmAvAobx8/7IWidAvGMI0AUD3UWri1lLNLDpsOTQq6k2wSUh+
	 3CSdsqrxvJfAV/QztjxnB6EB1u1tdar//liZACw+eGt/YaGUyPTkGsASkKdwdh1m5jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zs9wlt3NUGq4rmF+pBY1DmRNs7deP7CpIKSYUUx/3so=;
	b=y+9cITI4hOrwadRvnPmShfwoEafQNq8Z215fBHVbY7Mg7GJXCauha4In/jw6nn6B1oc8
	 JAeaJ26u4hACsyZe4+OtrAZ+gY8rE5S5UsSA3spne1W/3+dhDEE063rv1TVAuoP2aHGOc
	 lyboOzDhT9kL+cDka3tbTZzCWn61Pznh+1vnkxet/48eSeIi45zGVDR46yWBPdRXA1NJ6
	 5WRYz5f9AjHUnl8a8qKmUfDSlqKp5BozEursIkQIAGvO7OqVgOaLpGmClXxUls+vvfteC
	 ASxlwhk79YIn7rUpr8wrUaQuMAr24LwYN/POl8h1HqV3L0xvah/gkh7/0vSeONWh0pw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqJQbokr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32BC0606A68F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BC0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EqJQbokr
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-682570df1feso2312733d50.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 10:43:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798569780; cv=none;
        d=google.com; s=arc-20260327;
        b=aAuPjiEXEPpez6Gj7qoX14lTxrY3gKpbeK7AvY/zzA5uBYfV6oWU8kOKWfgkUvUWN+
         FXimSRpu8bmQFsQWYbJBOFQ/s0up/fgPaa4bbpajA+QvA2XJZOI7zgdD9B6G5Nc9nXCK
         T30BKTpPhyJprwn3Xcne5MmVqp61nNOJYn0atQRKtsrZ1+d/+st2B2DGu9etYyAiZWJE
         T+q6JZj9AhUVDFVVho3pNQIPOjBa6G4Hz+RBUXzGfHa+wZMAH22u9rgFa3/DVm9JzQKK
         sZC7oHtTZSYAjZQ9EjW/sZgRH/cLIM7u3INIHDKnGUOq9V5Z51NmFsWBGD87pMABG5K0
         8s2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zs9wlt3NUGq4rmF+pBY1DmRNs7deP7CpIKSYUUx/3so=;
        fh=6X9qOoMK05y4B0TMAfdyQWWhIAMjnN2QdPOfvoiza5k=;
        b=sp0dRWCOW/hmbfQc+n5C39zvE9n7mv+cIWKr+jbuggygUP7FTF+M6JHast8asLY8Hl
         7gLxRaCMeHzu259hkaXGHk1Ma75vCHgeA6hhJohfUAWNqNQy5PBhPwdSh2KYC+MUu6tU
         zjj+FG4orMW7ZcZpJZNzu1wS3D32+vTbJALIFF2VOgF4NYtwo+u06MdNtrNUz+yVtoji
         PkIzQ3sb+ac5TT2t5GJ6rN9UOl2bdOlIfbiGqHBHtFc4QlwogPBvj/u6EfzttWKvbSQ/
         6HaWIc0gEck5t/4vetkgfua/ipdBH6kImF7maUnY7prfdGMNq5hiQ457Ce7aym/ALwNs
         bENA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569780; x=1799174580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zs9wlt3NUGq4rmF+pBY1DmRNs7deP7CpIKSYUUx/3so=;
        b=EqJQbokrK5hh7qVxdryiHvUM9tP4rDqCytJxMDHZzVtk4USLsRaEzhoC4tZEMjw3vl
         ze6TkD8VJciwwwDw2/F4p2VKl9cH1VHPTylSvYRACBkIruulsUZHCRjInnF7DsW+6Lel
         2Go+e46DdfWLrMwVKhaGfwXUm4R3WPMEmS8ensMiU4juu3V93yQKWmIlict7oggOmQKS
         wKZnq0uL5kP8b8ZtKAmhSbciRoXZERGpXvXyyac3nQPJG6ZYF3y2/ZgwzsWHwiUXNwHK
         5tJZ3b/eMJdbN8P89HtO5OdJYTZMnjQlhaO6NIQ04IIfdudcCXay1meiU//PmiVZ7lkp
         2LeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569780; x=1799174580;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zs9wlt3NUGq4rmF+pBY1DmRNs7deP7CpIKSYUUx/3so=;
        b=WKjFOIxrWkx9dmhdZ2tHJ981yDtQeMv58z37faKwCUyed7Bm8dNXsoz651FfVSj/1R
         CNE8k72r3/7fTl5FJSTjjIbVm9dRYZA/nK7cqeco5uZuddugrdsD3Yet4ccIy+8a+Gk9
         3TFFFRtjy07e8sJ3zQg24j0KtjaRkMW0dg0YamvAn4SSioXBN5965z04EJOBwBTVLoB6
         RGlpnNrrMbupMz57Ymr7kEb0WKbNjnr9wPNy5bZpFXxb8OO1H8KLtpwvzmRLBlV7LX3H
         lP2qOxDh36cCu/l5u6QNLwK0yiiYvW+2YU1Cns9hqQsVdRfOlrPb7K7j0AJrrhls6EjP
         ue9A==
X-Gm-Message-State: AB4q+uG8szve4kHrk0aapsr8pp6cx6PYQyTTKtY689WaszXFq9RpVGvF
	C7QmFdFka1cmL35FT2EyRJleaDc4NDesInDhKF6HvwWzy2tWWZNJ85sFJtQSQLmROAHwOEvWPQI
	hS+9QuRrMzQB3xdHnPIup1iPPSurzAqyjsJTv
X-Gm-Gg: AZFdTZfhHRT4v9EBe+KUEWEYMUtrmcGz7QHAzSIj22bkZBQ0IDxSDBud4cJ1RpYHPN3
	ztvojTiNZHLODoSz/9LGv0zYBqgN++VyZ1HryU/QKJazmLFZ2PORCytBrFuaDE/XXyidfkWTUtY
	ThGKDISWeZgC0hMGoUKrtCiCCSKdWkbFI50f1z//B3NtYUDH2iSHdiugHWH12VrJtFTNOk+Bt8/
	Hkg/dNZX1vYws+4YYI/3VRr4Rcuj+bj1bVVJmyo79ujJina3NJWNgg1DioK+i2OIeJrKjdrFdFx
	JHLskQQxoqqEQ14xkXXRKbanmSCHGXxfFnvSlRiZ6mYhqGGpxTrQpki8JjggsF2qeuPhkuRePNw
	dcM1uaaTprRmiqShTsa129xuPdj7rtYLVXMhNKQjUqpnyVZ8MdgDudcu71o0wezYl7ga9Zl0DIZ
	xF0fqg/ZrJNWkV5VwvkIqBtZFARYS3rwibWL85i88Nsej/fswlebGUJOCyi6iYNkyNoMYIJOrw1
	klNeQE=
X-Received: by 2002:a05:690e:138f:b0:682:28f7:9f1b with SMTP id
 956f58d0204a3-68228f7b221mr6754783d50.70.1798569779928; Tue, 29 Dec 2026
 10:42:59 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <b5af70bb-4bed-4d31-b047-f348d99642ca@tawheed.cc> <6b2eddb3.b0cbb058.3cf4db.2294@mx.google.com>
In-Reply-To: <6b2eddb3.b0cbb058.3cf4db.2294@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 29 Dec 2026 13:42:48 -0500
X-Gm-Features: Aa3M54pDMhTZWUSzVFHJWk3n8JWrWxh4W3fC-sMeR2dk64m22ViqzYQZTYQX_u4
Message-ID: <CABBYNZJeprBnzD0BS7uiDvdxT13-bQX3BDe7HicdzOV_LCWtyw@mail.gmail.com>
Subject: Re: [BlueZ,v2,1/2] gatt-database: Restore app CCCs on reconnect
To: linux-bluetooth@vger.kernel.org
Cc: _@tawheed.cc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 25, 2026 at 4:18=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1253901/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.34 seconds
> GitLint                       PASS      0.19 seconds
> BuildEll                      PASS      16.35 seconds
> BluezMake                     PASS      233.83 seconds
> CheckSmatch                   PASS      238.85 seconds
> bluezmakeextell               PASS      76.34 seconds
> TestFunctional                FAIL      1622.09 seconds
> IncrementalBuild              PASS      235.31 seconds
> ScanBuild                     WARNING   860.08 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bap::test_bass_past_earbuds_transport_acquire[hosts2=
0-vm3]: AssertionError: Failed to acquire: org.bluez.Error.Failed
> ##############################
> Test: ScanBuild - WARNING
> Desc: Run Scan Build
> Output:
> tools/btgatt-client.c:1822:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
>  1822 |         argv +=3D optind;
>       |         ^       ~~~~~~
> 1 warning generated.
> tools/btgatt-server.c:1204:2: warning: Value stored to 'argv' is never re=
ad [deadcode.DeadStores]
>  1204 |         argv -=3D optind;
>       |         ^       ~~~~~~
> 1 warning generated.
>
>
>
> https://github.com/bluez/bluez/pull/3101

Copilot flagged a problem with these changes:

https://github.com/bluez/bluez/pull/3101#pullrequestreview-6547384277

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
