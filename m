Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541357;
	b=Ujx0uz4pFuHZt0v6U74ueK5IH6a9GPPl6Ax8vNmzkOklot/VwL0nXZIVBJyqxwHaxu9N
	 RjA1CGV5tB+I8BDFtn8UqKSwlKyDAkgYuyzPdSaId/TSXDHfdfAvMlGS77QeWKo0B+5nT
	 EX9QAq0sZGDhK5SJdcBqsW0IQoNDhVqViMDII5Yt+cAT1Fuevv1VZaqcWngObllS+0zR2
	 25ZlLYv0ZVH2M9nMBBMAsVuVO6NC5ysEBzR54BK9sONti7FdpSsfAVkKBYOkw4WdzNtAE
	 By3fCGlHDcL1XbGquNlrFh2G3yvs2X608vwjslqDPO4WLKvfHPGU+sw5U6x4TwVo11Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hs7enrgBR9SF/BEGYkL9Vz8j1Pp9bSXT5TE45DP3Faw=;
	b=YQc4s/10sD3sMt2vUFB9+RGVKmSuCVIs7kqQCYpwAd4Cx0mMQis6AuORAozBdyHLjwrP
	 zurXCKdnIkqrLWZa5fT3uP7oviWqUTR0A4UMI0q+e60P2Y4VYyPVZNqBpfdNNVWZ0rHuN
	 qKzB1SUtG8cCO+rhTGSO1a1eE25fYh2KKj4Dz7R1djhsXo5QtD56BDZMkhZYdDw1z2Bdg
	 J+OQWifJXiFMSKWLRwL2BFQt4m1yRkOsXx4hZ5o2h5BeeNXmfthftxKz2LH0VdMQR89Uc
	 TM4s6bEdv2J9s8OCGpum+XTszvYkIr9u3LLhS+LQLGpqTxgap0ZuD967br0spB8pwIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZw9VI59;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3A1606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 21:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wZw9VI59
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6806ed4e83aso1114418d50.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 13:02:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541356; cv=none;
        d=google.com; s=arc-20260327;
        b=iueXX8vttfJX1GYDzbFh9luWDikE8c7SUalt9PacmmAq8Y4LSCTkBFXiRXP+mbjUV6
         pMyfFXIJrarNq1H30TMYyziv/tb2ggZvCl6GEMQkGqYrdLyxWLLwcZvYvJvYcxUoiRy1
         kVthDLEKsvSsaefKYsZPr0euaonV9NHY8qJPpL3uSZOTbtc9Qx2W2KSL8Gl28Mu7+g/c
         o8nzCn5y6Jc1yisRMpwYw3H6azQ3JDXgg9ZbsQ4IO0YVA0vyhk2KTZN5VOYhFmAHxq6t
         67uIZCIemIa5eUNY3IXLytZ6dVaaoeFnTlLdh6P+TGQs770DucODXcV/ScYk1RyrxNLl
         sWyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Hs7enrgBR9SF/BEGYkL9Vz8j1Pp9bSXT5TE45DP3Faw=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=eFSkk80ffDatK1oae7kprB6JITekw1J9HA3HGhf50ykUK/xRzap4xnzbdUJvqJW11a
         lXtyKXsKKx23GbKDS2UXt8NRsPEX1Yz7X7Hlj97j8dEHRQ09/cv7tcnaKCpAwg031lC4
         n1xjUYju007IbupPr2obLDt8NjHZyYzgzp7yl4ItLAQDGiLUaZGeKHH3l4AKvDWyzVxW
         dIAZT5ZEhp9h/5goimLNQEUcD82z8p4zfOhcOLiEnSJQDiNfVp0lQjIq7Yjwje5U3EYQ
         pIFhG36MWjwCL/CzudcUSKgKKDEuKgG5BwqCtGF8hHI2SWuDXVT3na2pzKHE0ePa/K0a
         VeJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541356; x=1798146156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hs7enrgBR9SF/BEGYkL9Vz8j1Pp9bSXT5TE45DP3Faw=;
        b=wZw9VI59bv25Lu0Zk3XFnlWcxIZ+wO+JJtuvDCtDc13BegWQxfWzW+txjC4GFNCj7W
         7j1iJXYuhlJ5373qukTHrJt7bSjIxr4s8U8dZh81QLv+J8FOUVz+FRF/foHbmfEuIV+Q
         3UQzwm3V1ULfSnt2kGSD0AuPO5L6NckZ32Z6jDkNArh94aSMx3JpvuESTNwJAxVfcjj5
         /TmbTqRcYiBiHaqLFWp5Uf8NPjVp6ch7qdbhW115PkDwIkMb194y17PJmNwGmtSTYF8s
         OtEoPFEW2X47JC6hK8M6N3Er7DcLv7yjNi6xg9kJERlBoMZWgFnHvtYSsY52KteMp6ts
         HgGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541356; x=1798146156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs7enrgBR9SF/BEGYkL9Vz8j1Pp9bSXT5TE45DP3Faw=;
        b=RWopEqIaBieYxC3XTHAEyEhxq7Sns5Hhw/h/Q1PBIczIAOc6PMxT5EX8Tn+aGmh9rf
         LgM+FaECqXzfXNuZESx2JVCWoe5MNUmWoSDpjT/u2rPU3ibpacagfrqCUnLi3W5lePsh
         gPx5lMGWV5Apvy7fvIg1OOhIsjDANZ57UtKGf2ddPLM8H2iNaIEoArtk2T4O7OFnEFpB
         f2wOzOIwv82COT7NGn4eNrg4y0/aaVei+cAArIJUtUjJ0FuXoewlZ8Yv5/9WE9J2S6Er
         MQYM96l6xWcqdmIqfECWwwelNfP1vlbIwnuQdb813MOA8O5tkxMNS2uwf13kpBsKplSb
         qsRg==
X-Gm-Message-State: AB4q+uHNua78GA6z8FhqM4nHUv5PEeTWzHHOhrqlzsMY5AVSzCxYrvj0
	R/HW508MMPEwycwIVdrEyoCgktFBl0QFcaLBFErLv9RSzdnISLA3Syj5CxNLT7xau1mh+TOowuG
	qBYK36uE40h5/bcLAOplqTcCTdDuy8VbHvqZ8wxE=
X-Gm-Gg: AZFdTZfJMA2hZUQ9DhOK3GDbO45HXxJcpJDP5UDDoDKRqv0OpROY/bFqdSflc28XMH9
	ndhXdFcxtDvatDfQ52eNDPf91TmWv5dmNibYOh2Kq9YGz+dP7Gl/4rpCqwCrsYD4deNwEUMXXAF
	/ajGnVPhU/9G7d+j5boBVCnT/wpZUso1mCs1mhcLF4se7uA+kZk38nTbGqcTciW5H375bmhaJLL
	9Ls+eaTpBj1V5NsOU6x5+DbcsflRClPfDznogkDp/Cmznmf8xn597N8yIJqquQo4i3vbv9+QqIY
	n4PXd9kaPyfXr1TVZ8444NIAAA++QLRLi6Ux1mOUSBcxbcPagUVJEVcmwya/Ebt0CxlqgXDhoCa
	0L+oca9Atpp0MP+2ogKo3q8+l0tKX1oHXzhmgSf2Ok+h4wP89G9dV5SIXUxaSCDIVeXGFBAJ2wG
	dZEnuKKKtr9Cq24utNMv9gYt0Y0KXGyUlHWU7nqsglCLhBemgJ62VQIiXLpCWkQSdQycgfjVij/
	70AdB5H
X-Received: by 2002:a05:690e:47c8:10b0:680:c993:2e16 with SMTP id
 956f58d0204a3-680c9934ef1mr358978d50.12.1797541355872; Thu, 17 Dec 2026
 13:02:35 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217110628.1056411-1-simon.mikuda@streamunlimited.com> <6b23edc7.a8805e06.114177.657f@mx.google.com>
In-Reply-To: <6b23edc7.a8805e06.114177.657f@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 16:02:24 -0500
X-Gm-Features: Aa3M54oHohYaocZCkzUMCNoJUpIHN9b0S3jF1QrzjzUGIWrMZfiUT73ImhsuORw
Message-ID: <CABBYNZJZfyUMR3RYWR1sXoo-_QRcDQP_7pYqJfsEVSKwinZBow@mail.gmail.com>
Subject: Re: [BlueZ,1/3] shared/att: Add bt_att_chan_ref/unref
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Thu, Dec 17, 2026 at 9:12=E2=80=AFAM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1246576/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      1.53 seconds
> GitLint                       PASS      0.97 seconds
> BuildEll                      PASS      20.60 seconds
> BluezMake                     PASS      317.01 seconds
> MakeCheck                     PASS      15.01 seconds
> MakeDistcheck                 PASS      155.55 seconds
> CheckValgrind                 PASS      377.16 seconds
> CheckSmatch                   PASS      335.97 seconds
> bluezmakeextell               PASS      106.44 seconds
> TestFunctional                FAIL      1623.07 seconds
> IncrementalBuild              PASS      365.26 seconds
> ScanBuild                     PASS      1237.42 seconds
>
> Details
> ##############################
> Test: TestFunctional - FAIL
> Desc: Run test-functional
> Output:
> FAIL functional.test_bap::test_bap_unicast_hog[keyboard-voice-hosts19-vm3=
]: AssertionError: Failed to acquire: org.bluez.Error.NotAuthorized
>
>
> https://github.com/bluez/bluez/pull/3064

Copilot flagged 1 more problem:

https://github.com/bluez/bluez/pull/3064#pullrequestreview-6395424759

--=20
Luiz Augusto von Dentz
