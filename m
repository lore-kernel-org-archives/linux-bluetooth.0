Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796239581;
	b=S/dazwDDS9Rc1SDip0JsA5BWjGL56VfJcDkqw6IzMREWk7xzll8q5FrsJ8Vn1P4GSoJQ
	 wAnIg+9P/6ftP/xC1Ub3s1+D+RzdmfHQja6gfaxFHSaiWGIbu32RcKaHmgpRzFHU1QdNH
	 hdqAut6H4iJoZCJEqUzPlhts9MXmg+g4NPmFqNQiMpZCGzqCQItRpZrztUO9QIB1LfV/5
	 il7xveUb3RsGQU66YzPNfSIbce/KGHWRYOmEqzllOYC6ywsrzyiy04btAvw2vhYXfXdVc
	 HIyLBmRDu2ofzSYzGNKrbk1w4RYbwG7QttaoE54mutkSjn1IWrlVATXEwq2y6kMDIMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796239581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=99mrR/O2o1426i/32IUI4iY5mErcIwSzdnc9Dj9ULLE=;
	b=fdriOcuOVOiQBufiidFArEX/f5FR0r5UQIfNywzbpxkMpA5lrr8HH21rmB4SGn80OCNl
	 lD8DURDrbLABDSEgN1/I4bWtObulBkpF+VAj881zRGoFjV9yttGlOhtwaJjRS0UbXJlZN
	 Z12IkFph2ZAV/3wY9g2x0utcm+wju+Iyw+RaDHeyBTOCrAjYeTaRhI5uyHZAHH1iiEQdT
	 wP3UlSpJ2yxs6bW8WXCIgkxCIDF/umPX4dzEbkjaZlKa3OumDL++H6iDwOxDp/2LYCw1r
	 7/7AeYDqCpZBnekxLBt8tlpOt3F0ct83A5Biomaejyc9LEOwhcPxWIBLORulyy1ob5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HzbX+mN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D0B606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 19:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73D0B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HzbX+mN
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db35e7953so13746656d50.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 02 Dec 2026 11:26:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796239580; cv=none;
        d=google.com; s=arc-20260327;
        b=SJTti2o9OLBJdiwyoPAQ8kGvPJr//l9Uxa+zAI/fzNEtkDOVjKOGorBCMfIDlydcpT
         YtQ97aH3XlywJ1YRER3l06E+TnZEoZtkRL3CVWl61skkuO1BlacPWtVH7vNtd1q5sHxQ
         a9qYgs+iSO3Ye/ZCG7+qtCWIUe0LhDAa00Pu4obqIFYInNXgYzhn6qv5NJrFjvGJo2Fl
         LdBfqmHV4BkO9guXokBI1LhA2BiDwBRhwczhRemki7mrn6bQbrrngAoxAQnavCoZ8Pkk
         8i/WlJKpwZ10R4iBjg45Zzv9DBQc8igEc2YhTkjat5bu1JIGbMwvS0ZPBxKIIWerAP8u
         BbPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=99mrR/O2o1426i/32IUI4iY5mErcIwSzdnc9Dj9ULLE=;
        fh=XJYgDvkETP4e4OXOI39kHnN3Aa9uPpApAZWb5/OMrns=;
        b=BmIf2v6lhGEE/bX+D3TMJCdtu5qKiRz1Fc9W1Y5SYd3GFk2DtRg40I6NXabq6H7Jm/
         FY5wg6TUIPsRKq20sDjaoE7hkCGnQ0Lg1aqLpdv8pWB2Lq9xAJTUnyvNaM42x9ry/Oqa
         TjqSj91QbhyVim+MZiwwslihyh9e//SW049FGumqJsy5M2B1NqCp2JRQ4RL2MWH5NWGh
         FJRf2dH6ejNabvgpSe0SyLYKTt1ghY4ufz3X/sp/6HiVfBwiHARlEVvNi8b8kplEidXL
         aSWQEjsVxvU1TBwHFfIK06yQYJjRgMtL+MYjZ27HMd/MnMCiqL/otk+1824VZDbAnnAl
         5MiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796239580; x=1796844380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=99mrR/O2o1426i/32IUI4iY5mErcIwSzdnc9Dj9ULLE=;
        b=0HzbX+mNdHrFNKw5sfAyxEbnyGeuFsGRkfc0XNP2L7vAmz+Vi1Cqo1XCEbuJp4STVo
         G0u6XFV6d7znX1sGky7WnAc5DqBu8/pBHXnAgvAyPVXCa8nxNH7B5QHoazliDJdVq1mg
         I0zgrv5UyxyRQbFitTbsGTvwwsev9ZpF9FB6SvM/h6xZfoALH/pgof3QGOn1v+l6yZnk
         bLy8PQIQpp8o0xThTFw2i+Gd5uyjs22pwqRTfA1Avjruo1B4l1LdbnsZQXgArQ9Y9zsK
         xolCDMB1M3RNUXLCWs7MXUE/4yuEycgDo7NLOWXqxopYlFFwhC9AsVYDbjCa9SO9pW0K
         ImFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796239580; x=1796844380;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99mrR/O2o1426i/32IUI4iY5mErcIwSzdnc9Dj9ULLE=;
        b=t3bx+BN1xtjcjduSSAscdt52umGOWIPqJ7Twije+bCnQvSiSw5AbD6rzISsHQgT9t4
         HsiSTCF9zsSsGVCkVCWEIIAUgD+r4J1aP2HabVe/wbycurc5FwsWiI70QfZoDrgT23vG
         6uGS4kGPvKCDgx9e92D7zyiCTrOLlsY6qiJOZHvNjqQz6peNVTeRliIeloVRdj2VWtZ3
         YWey8Xk6FJ80Zx5xPoOVTIK4ibbHBYFeSF3nZjz/FShPfiIfVDeUJsR9rCF2fCPlvyFW
         Iln8ibwaeEGTXGROoQcVl4sDb8kwYZY81Db27k0Wf7JKYNlh0e5qGNB4cUIjtVLOG4gG
         59rw==
X-Gm-Message-State: APuU4Z9niWflq3Hfiwg1bCVHWHYormNhRSFq+3XwT/7ijYT5+4AgRAgy
	VToeVjj3zlxzs8nWws15tb7UyQb8GFayZCd9BarO6wg7sQ3wTaM0bx5ZMjC+t5zTCHygHnd1kqZ
	SZ/zlHPTLxM/Bosay+PW5AJCcds45wqEnckMIZyI=
X-Gm-Gg: AZFdTZdcucGLEXJ79c+ZoCfWmNXIvEpVxqg5mMUndMOPDrT/VlmrhQWd53QD3pX9epZ
	UfJLWgyVfKS18q8jsOIcfk9Y3JRT9LsIGPaETDDGM82mLTGjE6rL43EoGu/Z/6pXrv+n+2UsT1s
	MRBtxw+9M0wAMq6tXNuFIp/Bb+sWzsGYBHW8mKKxc8nApTUNk/bh0IgVv+otPDOgBlDr0bHbEH4
	TGMZbNKddADsQ182UmhmRW80tYJMgi0EbUVHuonAy4lbXtmHSKbWb/NaReJlXt+jJzl9WFqPuj/
	tDZsEJIDnQWPnmubriJlN6krDnRU0JV5JqRZb+92Ho4Q8WiNdo3QqAREWJtfrDcA8EnGs1ulKaj
	5Km9M3/b2JCECjHDWH4ictG5B7FpUwUdLVL6ETDXBDKeKNH7RXxAEu1upm4gT4UBoqkmYb08/nw
	xhlTlI1d1phV9zJ9kPDu2YBm5dirxwJU+d9WQpTv1oiI1MO6FwjH7eQzKF4d/UnNaSVgeUuD1QH
	nWO/g==
X-Received: by 2002:a53:ac99:0:b0:67d:ab75:a921 with SMTP id
 956f58d0204a3-67df4421045mr14659242d50.34.1796239580311; Wed, 02 Dec 2026
 11:26:20 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195330.3564672-1-simon.mikuda@streamunlimited.com> <6b1059cd.cf098c9d.21e0be.526d@mx.google.com>
In-Reply-To: <6b1059cd.cf098c9d.21e0be.526d@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Wed, 2 Dec 2026 14:26:09 -0500
X-Gm-Features: Aa3M54olEXiYZfyJN5Ow8X90230NLCzZSWEHj79Udikn094NLpOrckCg4xtJ0os
Message-ID: <CABBYNZK1f4SvU5pxQXrMSt3gHO+D92Fe9rnwuQDK6iFfW9PsNA@mail.gmail.com>
Subject: Re: [BlueZ,v4,1/2] device: Run reverse service discovery on the
 bonded bearer
To: linux-bluetooth@vger.kernel.org
Cc: simon.mikuda@streamunlimited.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Simon,

On Wed, Dec 2, 2026 at 12:48=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1228587/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.70 seconds
> GitLint                       PASS      0.41 seconds
> BuildEll                      PASS      13.18 seconds
> BluezMake                     PASS      176.20 seconds
> CheckSmatch                   WARNING   180.33 seconds
> bluezmakeextell               PASS      62.71 seconds
> TestFunctional                PASS      878.43 seconds
> IncrementalBuild              PASS      188.60 seconds
> ScanBuild                     PASS      595.12 seconds
>
> Details
> ##############################
> Test: CheckSmatch - WARNING
> Desc: Run smatch tool with source
> Output:
> src/main.c: note: in included file (through src/device.h):
>
>
> https://github.com/bluez/bluez/pull/2958

More copilot feedback:

https://github.com/bluez/bluez/pull/2958#pullrequestreview-6156093784

> ---
> Regards,
> Linux Bluetooth
>


--=20
Luiz Augusto von Dentz
