Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140510;
	b=BxgYynPEwgivnHXbrOOEUF76dSfaipLbZ/IAto5lYjEnMpk1/4us2cpQ5anAHKyQfaDD
	 m3BGz0fTWstAgkFj07sMN74SJcAwtxwcVXJambKB3G4KSUaYnrcopoHX735K9Dl6lWkBD
	 zOamTk6/M34QnJ1jpguCRlSb1HRAfX5e5wh4hkwxduxRc2Plug5ans+tffT+tRjPUWkLM
	 SY+VWaeYWm+ZW1LISumJKHVhAS2oEFT1Lz0aa9Liu+P8SxsJFhc4kVpGNTzhVsADZkmgV
	 LQy2lJbPjVamH+7cI1sccHL6uB1FZeOMq7zWton9FiylLT/YQBsbTOarsEnzeraKAeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ek2qP68i2Q2xqmNgHrtbBevaD26yhXNcxBTWV53J6Hk=;
	b=xcZW84WHS2uuCRs+2DOCsYcLBFMqixAJS2M0hXK/Yjvx7fsELfx0aydTQxZUUl+njXdl
	 oPm76NvMXL4AmwrMJzfDN9ULvKKXTG3vatMwlH10WVbV44gjj2N/5AXcnS8RWwonjB7N0
	 2u3sTQcNPZZmHNOshoqkFkvnXRDHBpnwXI6/4cH6KWU3PPBR5sc4Dn/rN4dqYw9x8/Bqc
	 5+CTZXMdQgPuCa4fAWHZ/SzShrpe9Vpyl0B0kfCfjg/j6fegUhTC7jDRoGxGEnE1pdYnd
	 SEYzUYt206fxa35pjJjOUIF5y+htO8kN/0I1rnJ30f54wp/GQ1nPmRbJiz5d72fMHuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDTNwzs6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E187606A320
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 15:55:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E187606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDTNwzs6
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4ea3c5afaso84180017b3.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 07:55:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140509; cv=none;
        d=google.com; s=arc-20260327;
        b=c3AB3w4t+qW2e8/NrhThPBSiDGIRtI15nZleiSymB8XakObOdpplVO3Q3qiRVrWV/I
         Bfk3pV5pROb9F9gXlAC0LSkWdTF1ZsqNrS6sYF4UmuvynMgdbmOQi8eiC0rmnHWGhQeG
         ZKZib/UevbmymZbnlYiTHZ0kcUVeuFQK6gDMXyFpmrz1s3NnOM1jL+Y5k3qelKIf12QT
         9YrMSbgXYvOs44RLRERFVqkSpQnC9BVbrq5h4M+gP9M2oIYDKcP0ZV0mIzVEyOmNJNM0
         gu+ZumQYf2g5TGD1DsVrO1x9Q1coEZexAT+j+muxjTISCKQFdDURgxiaisVH3ZDg1F6g
         xAew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ek2qP68i2Q2xqmNgHrtbBevaD26yhXNcxBTWV53J6Hk=;
        fh=bjNTYyzKK6FA8pvC0XGJPcIPYjYSb/cQs54EQqUermo=;
        b=o3gHqESyVHwDR5DGRf9hNj0S8tPZIJoBTLxM4bROnNiW+nysJAajHrrduk9MS7Ip8r
         QZuhCZmILzHr+O/75MKEvfXzYt8VfZzSSXFhCiveHyLEdN9DaXsRPEmCSI6mWUstc1p0
         fvpdUfnvIA179IOtiKbKDwUeja2IX0yp9vrp7+lNog9F5sATmgCwYICW3Kv6cOPzargJ
         P647GzF2eI93jwkG14CIQIvYWrlPP4i54MmqrVAMP3gjo8Jm+nnWkVB0Bf0HwKqCHDB1
         DtQEqO9konOyyETUFPV6izqCjhwsgmccVvFa2srwu16kexNqY+ArE9E046ucTmGnXaqZ
         MUuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140509; x=1796745309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ek2qP68i2Q2xqmNgHrtbBevaD26yhXNcxBTWV53J6Hk=;
        b=GDTNwzs61X1W+rpMbMRyuM89rspY2ki+PiHE+cUCf2eIVP6jttWD/D6M8vIZVlLfOn
         cLhj+7WQcnguF67dC+z3BIEpl5QgjQ2sl7UP7p4ghpcFAhtvuW96UPavMr31ih7uax4D
         Td/WJuUW0g533CWC+ZYN9AOGWe8rObKGIwZH3M8NG6U9RfbZLe6ZtZw0hr612834kfu8
         xJ+rO9jqD6suIbhFoB5HnfO8F7Nwo7B5YLByU8elMZiZ769gCYel7JpXYnKH1rCdSNSp
         XKMpfGPCv95np1baVAK3nKC31ZSig1JBGJkZ6UsyEvAZ0wFNkfNuD3eqpDkF4YCJFNl8
         hXvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140509; x=1796745309;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ek2qP68i2Q2xqmNgHrtbBevaD26yhXNcxBTWV53J6Hk=;
        b=RcZPkmxQtGQsPc66j4iobgRlceNR5qsehZgBAAvhWcGrCDwcfkMeRwuSlK0xaSnoRO
         ShuOXOFPdySFWCLSrCcjrl4XPhTbmD9xtCzyXQ+ZatTFA3ec7okcrcRvu71GSJHc9Kwc
         92l24y5Io9Qatew5NnODM2n9c4OpaLHV4cDMgST+tbWAjo3COjtIo0t5F0wrtDhcb12J
         iFu+Czz2AGGi0zT9Lrl3r8CDORiyuSzvgoDW0AnNDyFJz2YZHevKaqUeG6jIUPgXDmEt
         JPNiUCOZ6A97XfeQV/fk9BwaTYYNr5iZMOkYvRADNM7ww9ceDnln1ytUeUvpVjtmc3c2
         giDQ==
X-Gm-Message-State: APuU4Z8+vUyWrBXUx7L/s6NB3VhDHuBHG2SFyouAiovVVHXwHUfebsjm
	/iUMqQabOt/G4OS/UHcgmuF6QrqDDCUtguEIEmJuSVXUOvYr1CtOAmM0xloNwT5KUnGrBvYKdd0
	OWo5UU4f2xmbdNelu79+rdpjJsCU94gPq3cKkOj6xZw==
X-Gm-Gg: AZFdTZfHmAv0fdtEMW47Wjr+BICvKrxxrkgwzi+zwwvIn2KVukisbzhWMyVRAXkQtwY
	iQK3LuoJglCWepmnLCnwyYvuMABWtZaSW5UY2y4r1r6Jt3jbRKUmA7eGCadN8U04W2+6arCYduf
	4Z0BuVJWWdth7j8QCfGk2E1FAlfb0lE3Nx2IuAMkf9dtNHwF5lYdL69vMes2hhZowutMYjMXFGq
	12u7jp8sl2woEoWJSVptQgcdcnz8CPW375Tw6xSfDGY/qiFU3FVSqmb8aHx+tQc+kcVme1ZFBlF
	9GXhbDh4rRgLyX+LfTybGRVYZ4QDxjp0ny+X5trjPg61ZAgmMvitoAexJ2AkPImBm53yEi0bh13
	4c3UtRG+VfOwClnIGQ57gy+4RpOMPSqk6hA0bAnF3/Gz841QfCYG1GwD0lyRYCIVOhVG4zU46zj
	OPn1hpnmbt2Eo7THa8Phv9RS6hFYM23yTJarOvsuepxWvn8jSfOQP9oQDTRwE=
X-Received: by 2002:a05:690c:300d:b0:8b4:ed65:1f63 with SMTP id
 00721157ae682-8b520533c0amr148107617b3.110.1796140509080; Tue, 01 Dec 2026
 07:55:09 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129063444.120414-2-frut3k7@gmail.com> <6b0c1261.e20a777d.35bfd2.f297@mx.google.com>
In-Reply-To: <6b0c1261.e20a777d.35bfd2.f297@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 1 Dec 2026 10:54:58 -0500
X-Gm-Features: Aa3M54pbbpDWxxhHepDRj4Ix2iY3Lo6qRhUBUt-lL5Y0Y1IC_zn3wc_YBd-y5Kg
Message-ID: <CABBYNZJxza3ngYA97tiCe61ZCU+E3iW+3atDCJmXvYKN9a2tAw@mail.gmail.com>
Subject: Re: device: Add per-device bearer restrictions
To: linux-bluetooth@vger.kernel.org
Cc: frut3k7@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Pawel,

On Sun, Nov 29, 2026 at 6:54=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1225529/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.15 seconds
> GitLint                       PASS      0.33 seconds
> BuildEll                      PASS      20.30 seconds
> BluezMake                     PASS      320.10 seconds
> MakeCheck                     PASS      14.51 seconds
> MakeDistcheck                 PASS      147.83 seconds
> CheckValgrind                 PASS      355.58 seconds
> CheckSmatch                   PASS      317.99 seconds
> bluezmakeextell               PASS      101.55 seconds
> TestFunctional                FAIL      1355.03 seconds
> IncrementalBuild              PASS      320.02 seconds
> ScanBuild                     PASS      1211.95 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bearer::test_bearer_allowed_bearers[hosts14-vm2]: As=
sertionError: assert 'org.freedesktop.DBus.Error.NoReply' =3D=3D 'org.bluez=
.Error.Failed'
>
>       - org.bluez.Error.Failed
>       + org.freedesktop.DBus.Error.NoReply
> FAIL functional.test_bearer::test_bearer_allowed_bearers_persistence[host=
s15-vm2]: TimeoutError: Timeout reached
>
>
> https://github.com/bluez/bluez/pull/2944
>
> ---
> Regards,
> Linux Bluetooth

Split the documentation, tests, and implementation into separate
patches. Besides that copilot flagged quite a few problems with this
set: https://github.com/bluez/bluez/pull/2944

--=20
Luiz Augusto von Dentz
