Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060891;
	b=j11Wl2Y0N5P/0jtAYNCZfMWAV3NyfQF7bDHOe3r8+FoIJykljzxWNNdfdL45k9T/cqx/
	 JvxcunquCzYC2WaPhgkwCPTsnpc5hQxRl7pv0HuA0BglwX/bqfBb5hHbcEZUVNMfUBTJ7
	 WdzkJ5iwUgWj2hYX70zn7vQtnmNCr3A3w1KZS69GqPXCqSOLJWFJzV8Xs5RRUBnr9GWfg
	 vpHq1HV5AbJfv74SQb86rkihhAJI0xwBROI7zCkPUvj7mtqj/XneJkxG0FF+kToFISNSi
	 hq/AqYlPyQLFHgKs5mCmi/beIp//srfQ4UuhUUBYt48ulqAnyWiBHo6cStRjQImulKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xh9uAfjRDFGpdwKP6GvZg9XKnF3R6lzsDHUD+t9WePw=;
	b=NdzouAjip6BHeGOBGiJCsG4CGQzlaHjWSqH1V4/Y5HZvvZdz+l1+YaZ/GJD3BzGGFOcK
	 8ISS35bnb+oRVbgf6EWGP8e3cfBY7y0YwWHNyZq1nnwAsnrjWtbN7poM28uTRPqrsNG7O
	 xYlmNn3jhmvK7gV+thnGY/flfRJ9vIDAJOfMl7PPQ27wXHqERL9D9clhO6VZporRiO/6U
	 0Pld+ZHyJZAFjotpwKL7TlvFkFUAmixL/WbfTzsDWbKJWIuL3bzQ4dBnEOn9/zmKkZkxB
	 wfjHRwmWXU6HFLX1PNGcbdhXcp85ErByfbNAeamr6a7fED/4gorvURFm2o55yyWYU8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lySPxsl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3A4606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 17:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lySPxsl2
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db23d8892so11442264d50.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:48:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060890; cv=none;
        d=google.com; s=arc-20260327;
        b=d4fupHm+zAzCmifQOFensHirx5Ej0T1+gnjBbRhMJucY5LUqb+++ubZRvXyKF935fM
         L08TNyIzJk9BZ6t7j1f4PLMb/uARdJHYEzWldLCoAXCi7ZIJecdTGmnsnVyoM9zyw1X5
         qyiem9WjDkgG3m90zHBt5Dk+AQztbkupRTojkQBGjhbGMp+Vkc58E20SPf76CyhDvBGt
         S7wQpIB+DIqOLurRX3rOdR+E5n7FqZOvJ+tf5tvvcFSRc9NyemSRq1BRKxtyNIsQ4rfA
         /dRJTsfEOqTTPR6Mql3lSFYxip233mIXdVFoIAUFJQ5FtAnH+w13z4qALhot2uqjtJBV
         smVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xh9uAfjRDFGpdwKP6GvZg9XKnF3R6lzsDHUD+t9WePw=;
        fh=BtRqRnumEEWuJuk5h5pJL3UpIUB/ovQ73D1WGRDeF60=;
        b=n7wswbhOSCQ3cnpEAMypAENVNIg0/RCvZHN4zRqc46miuAFpo7hwsavG4+EFC0fktu
         t/dRLcHIImOsCflihSjJLHgjxevV5v5qFdRf5RIOvuhkU86Q+kbXDK+pa3LbSs1n/S8v
         2+CRP85eu+Zlot2xk8N7aAoMGx8tPvsfIhDpNBDtO7vQOv8INtjlNzog4+KkihuABZjH
         cZM1cC78KP2tuu4XgJZ8VTUE64uu5YO3wdxEU3sdyBWO3uZDAhtO1uyT554E3qbsC0n5
         JQR99Yxqgptp7hyuBeQPrFb0Ysd+Lemg2sk4FANSO1SeFsbb/pjEHZcKR3JUtywuL5DM
         36CQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060890; x=1796665690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xh9uAfjRDFGpdwKP6GvZg9XKnF3R6lzsDHUD+t9WePw=;
        b=lySPxsl2iErgg2bs2f14pkVwuanxcWnczU/ZZvJ/I3UNI/tdGZUmiGhyaXOISVbFJm
         6OcYrlgkMtNx6Ewvqefwb9ZBz+yzHU0sA1Ut+OKBDPDgzKgL90a64DtaSG8NcmNLG+x6
         R9cCb77auOE/nTEqCVNU/hNkTgTBGcBcoBDDQbIwaF+GpS5msFS34jnFN0hCguLlnLlK
         v+HBjTke5Tm2BbxgGHp8nSuoBZeRDjgpQ3jUpHXwaGO+wQARk34UyDKZE7P/z9mB7W7K
         uj5p29ChApQVRSe8QP7pMCkAK1WPHDg5zpG6G5zeBOHzoX98Jdb3TB+/+nqpBWDAwkcu
         j+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060890; x=1796665690;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xh9uAfjRDFGpdwKP6GvZg9XKnF3R6lzsDHUD+t9WePw=;
        b=pEPIAjRRFd/HZzfOwEfk3rDw0d5lAU1nM9O9nr/n188zuAbTJaymSbhbjY9YUUOKTV
         vSriYi4LNcVC0w1Xkom6sxxQWZwDbI0RNuc4/+0Whb8XKIYkS1tZFvv13cqlTDTNyIUD
         KFfgRTxc4YOvZHDyyinLJLozw2FX0mV656A9V2ARpo0AEfYA1dqW2bqWiMgarYF1T38g
         yApvvz6hq8wTtjGBGB6xwu+og1/1IRrgdjC+fMecjQTmec+DFSeIEAXZ3UVRZQymOpCS
         YWRyuCdHBBU/KDJ3LrHffIH2KNu6jwZBVrBgI+t28/ZCofNTmYzX2YvfIN7BZNRG/T+V
         BTzg==
X-Gm-Message-State: APuU4Z+1y8A8uueuFpk10zertVfSu6PSKH2cbsIsLfiGnKoFnVYfDsdD
	JUpeMj5Nzf3jZDiulGMDvfErqwE9IqxkJ3eQZld6dfr17JkFLk8yOqCXgnIBhowBfGtydKPTB2N
	xFi1UjULT6grRiBoUe/3ZmSQnEDdaZGFapoglGD4=
X-Gm-Gg: AZFdTZcKdbvRWlQ6DqZc+czf8jG3+3iBsVh7atbcX4+YCLzKAF+keRpiWyB3BQ1x0Ex
	9eOCQ4s3BTRET89c+Kup1ps5/NGkeWd12L3BmLBg9FFBsUc5Ib7bOJETzncovgRaf73RNNFs5ci
	xQXla9Ql5CH98kPNFgbmy/x5DX69f6O/VI+OBw+RWKGszadUDFdHcqN2suw0swA1bUTk95mMBvo
	Qqyn41nkOCo4Epqtkp2UdnRYu0R4NwYlaQA4BlUBfC3O0uJjlvCM720H5WawLJwYSw7D/xBft3h
	JvqLLFIvftezQUG+DcNeUpjK3Gaw8Esss0+esM8fBYKWrwsVVEb5OUcESFIqCYUCIhS12NmRdtw
	9vm0etGnu6aMK7e3ie19uRN2sIQDAdu5vLrbGOwR+6DbbRP6kghHXru4zWPgrfm84/qL9Qm4wGT
	F7zFqi6on3KwweAxh/UpQjaMPtUYMZeYV4ucQojBhoAHLQhpf8TsgfY9944nk=
X-Received: by 2002:a05:690e:1382:b0:67d:9d2b:91c7 with SMTP id
 956f58d0204a3-67df443cac9mr17317562d50.54.1796060890039; Mon, 30 Nov 2026
 09:48:10 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126234701.215190-1-zhouer@gmail.com> <6b0905fa.51100f89.32076e.ed46@mx.google.com>
In-Reply-To: <6b0905fa.51100f89.32076e.ed46@mx.google.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 30 Nov 2026 12:47:57 -0500
X-Gm-Features: Aa3M54plNIP8ejHVhJhsiYn23Cp1i9f98VumxQY8wLobUigKaj2kH1Fq-18XUQw
Message-ID: <CABBYNZ+f3jbUS8zy_702Qf4LrHAYTREBmZ5MRsFYhQ7K=nO=7Q@mail.gmail.com>
Subject: Re: Bluetooth: hci_conn: Don't leak hci_conn when dequeuing its
 create command
To: linux-bluetooth@vger.kernel.org
Cc: zhouer@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Enjan,

On Thu, Nov 26, 2026 at 11:24=E2=80=AFPM <bluez.test.bot@gmail.com> wrote:
>
> This is automated email and please do not reply to this email!
>
> Dear submitter,
>
> Thank you for submitting the patches to the linux bluetooth mailing list.
> This is a CI test results with your patch series:
> PW Link:https://patchwork.kernel.org/series/1223800/
>
> ---Test result---
>
> Test Summary:
> CheckPatch                    PASS      0.52 seconds
> VerifyFixes                   PASS      0.10 seconds
> VerifySignedoff               PASS      0.10 seconds
> GitLint                       PASS      0.24 seconds
> SubjectPrefix                 PASS      0.09 seconds
> BuildKernel                   PASS      18.33 seconds
> CheckAllWarning               PASS      20.81 seconds
> CheckSparse                   PASS      22.02 seconds
> BuildKernel32                 PASS      18.54 seconds
> CheckKernelLLVM               PASS      18.27 seconds
> TestRunnerSetup               PASS      406.22 seconds
> TestRunner_l2cap-tester       PASS      14.45 seconds
> TestRunner_iso-tester         PASS      10.20 seconds
> TestRunner_bnep-tester        PASS      2.73 seconds
> TestRunner_mgmt-tester        PASS      81.95 seconds
> TestRunner_rfcomm-tester      PASS      3.95 seconds
> TestRunner_sco-tester         PASS      4.92 seconds
> TestRunner_ioctl-tester       PASS      4.01 seconds
> TestRunner_mesh-tester        PASS      3.97 seconds
> TestRunner_smp-tester         PASS      3.89 seconds
> TestRunner_userchan-tester    PASS      2.79 seconds
> TestRunner_6lowpan-tester     PASS      3.94 seconds
> IncrementalBuild              PASS      17.15 seconds
>
>
>
> https://github.com/bluez/bluetooth-next/pull/1236
>
> ---
> Regards,
> Linux Bluetooth

Netdev sashiko found a problem with these changes:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261126234701.215190-1=
-zhouer%40gmail.com

--=20
Luiz Augusto von Dentz
