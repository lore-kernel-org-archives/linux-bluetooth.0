Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798010796;
	b=YK0y6t/oDuPFpIEFxhp0TgI8kG+DgZuwEWPAzuyBWDazQpL3ddoUehmgJwP4YUcrs/K7
	 rMeVpqIpLmgTbnO7f55dV8sgBFwf1xi2MqZu0sxlduKwM1Y/1EPJN3FdUctTyk069RTX2
	 ECHdTq8Wfm0XTzcXO1wXwvav9/GT3VH8jabLim72rKTUjSlGI6zSrZernxaCFdT56UAcl
	 uSUusqaixD0ypkEmH2R7EUaokMekKmdxFGBIqv2L007WyakdWh06chwoB8FcZioVR8h6B
	 1QEuPHsfjS8fTFTUAEybSs96nRTSHFecaQ6ToBrK00WvumbGVocJqTQjA3DXn5cnOyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=a1YS6MAR1prDAVU1m1jP7yD0wHNK2x34gWpwAaRiQNc=;
	b=P3AKJ45Y9hhq8B6vA68Gt6QqCqD3s4vEfcHdGORDEvzhYoO5TPMwCpsNRHswkhLKqRuB
	 B0UfbjmQMrd8fgYcdKwAKWR+Ux2VdWqv7k2/dQuR7hJX1BrADoQoUUGzL2NZET2xvVwiA
	 rBx3hYNhHWPjzZ+H6rqT1Riukyji6C6SGVhwmG0MQG2ItiSv4vyEaVaexkvyO29kxg2PT
	 0SihVTgFosE8UC74LYTZm0unnE35o458ugJyBJcRhd8u+6bdRroHnKzOyUhoLJok5ZiIy
	 yo9GVyZC/rT1Am8PcNkedER752ncp6OwSSwIoe0pKtjGuR2vMDcWExBiAvgU/dJuFKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUUMNmZF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEBD606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 07:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oUUMNmZF
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-51484a13149so1282027fac.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 22 Dec 2026 23:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798010795; cv=none;
        d=google.com; s=arc-20260327;
        b=avB0HldUxrC9xoA8x/ONzifY8+OFaTbTCyTMiA+k8lMIYUJ/BMF4oKxuNWxlyLr+LV
         N+HtfsxLUpPvVx1WmRtn/8ocnH2d0z6gG2QMQGogrJ5XEsGdvRPSpmXY8JBMkXqKfTBB
         HfhTCJQ7cJofmaRabZOFmrI5hh9U7LsYOdf1omiMNjL554yAfFB6SVRx9SZkK9AS/bNj
         4hm1J17fxQ3fU7xreFlb1oNrgJIZPRIClEs5tzmzSar0NWaf+vlz5H5JE6Hik4XAQqrN
         y+U/8jlP2HYnnMuSej+oKgawYC/fJu1ufHPVE9CpW/TAZkddCBUOuOgvtaCSfhE3ftgm
         NP1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=a1YS6MAR1prDAVU1m1jP7yD0wHNK2x34gWpwAaRiQNc=;
        fh=ER5isRMQzvrYF0sKA/AUY+hpZz7BuzOi/04n/XAG24g=;
        b=YMJ3GsydS8kICLLF3r9ac1PkfoYiUi5qJ4gAMvLzDR63EjneJy1YRBS5CZSYCD/SJj
         omcRShUfVQYk8+C/CxBsaBaBzLQMFBanJ/9SyqnR9/UZEptdEd950SQG8TCijLnBqx2j
         h6xy9CAvw7q01AWoER/VrpWAfNsHvTk3MRl4+o4I1K/gIkZt3XJ5E9/WEZHWiv+XrwHl
         yEb1b3iMIpLJUOIMf9Yw+B9IsfyImgEvivfkm+JC4AxA3P84vdZ9PmJd3oIe1gJJPnZv
         98gNDmx/wapIApvpEsOwI1RDxxsBy/ifiOExr7qBkCvYRwwikQKSnNBNWGWqEpDTsvBT
         8oHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010795; x=1798615595; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a1YS6MAR1prDAVU1m1jP7yD0wHNK2x34gWpwAaRiQNc=;
        b=oUUMNmZFOzmyVuis1QQT/H9LWCphhoZrwUDpss9LS+UJVXaIUCnn0O/wpfjnCLpza4
         IyUbmFb3gQslGfh/gt8mL2qzO2jw6Xa+PpSA4e/0MNJIkWmHyfg/TBKg0AvagkVM3jr+
         QOjZny1edhnHDAujUFFueRicBcA4n/7FRiZgZGvmUjC0g5maB9W5RI7XxtPpRVrvjNP1
         RAVGOOMTExuXrfzZFwn3G0MhxDiTX29FXV+T7CJXurb+Mf6IY2YcSjyet5TEFPbpC+qv
         8NlSs9APqgML4AiW0WgTTkZyQDOHmaYgp6/Zyx9RlIGUS/OxG3JgIN8fWMj/OVT26vMF
         QKvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010795; x=1798615595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a1YS6MAR1prDAVU1m1jP7yD0wHNK2x34gWpwAaRiQNc=;
        b=ZQGN2URPdaYH4gbbJOAHy9YGTT8NUEkgwubeQ1BDX44zhP2iKRQrv7+aODzaTn0yjg
         /MdVA4W+sIGP/CS3t0NonKywm7QfjcPmBcSqMHA5jpoGPohdHGtFGq8O/PYRN6lR7Ita
         SWQBpa8nXmaQ4QcLQfVw0XkiNmXodROW2n+ik54a/iKaxNA6coEUyi580bnJTpsQYN58
         ZIi3+32eXbTKm1iJE8N3JEq1eRPV/YWcGmH8VpvP8cem3h8IaV3qrJSI3Yx4To2sP/eu
         jWwBXLEvR/z20SWlQ9FV4QSCjUHoe1q3r3PirB3MjhYbAcDOOi0IuF2g5XdaAqQFYz36
         CyZg==
X-Gm-Message-State: AB4q+uHk0askw0J0B1KnXEKgFylssRlUWsa2HbIqB5XuVGEfeM5RyJMj
	x+P8vMPnyy0c8+x1eGTvkL/OlHcoWqQFRl8DItK1Zl49AifzNg3NlQC6rEmsdrJTaEDjUaBEJ3r
	v3Ly1RQRPdKubD5DivIkZgEcMZZph21E=
X-Gm-Gg: AZFdTZfcoAKq4U7BMNLDqnrulwJroBlcb+tVKT8MotlN3RTr71vJ/a+s6cKaI2dt71K
	wUMAHaqJBhKZzMytyRiBBMmVTgwVaos6VvpofklY4VOuMFwx+9nmliD8u5RFk/3Uwms9U6smlHG
	VGxr2DCaIOG5JXd+cIrSLusU7snrs+MWQ/o7ZQKh2uPwXutgb/Y/OsgxbY9+9qlyr+6ewRQ8MJI
	qrD7nrWkBMXnBTtFx8IrFAJFCn196DppS44Fa2BGunMXZ0H6mdT1DgA4E4VimpyQFsMWgGOhf2T
	bwkTmkiSN0d/Mug21BgiudO+HKDo/aKTcsAcbtupnGeTxy+NVCVMTTo63bB+gBXnXZdauJJ5UJF
	w1j1utDXrzTkicga962+hmM4ta4YoB/5QHi0VWT8MzPIfr6h4AwrWCbOG4maWucel7uL6ufF75w
	==
X-Received: by 2002:a05:6808:5086:b0:579:f56d:2c9b with SMTP id
 5614622812f47-5892cc7a846mr3747012b6e.15.1798010794923; Tue, 22 Dec 2026
 23:26:34 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMuMMbpaW4fW8of9du4qtiCQ5AumNcXZ0ijKZf6kCBhEN67Tqg@mail.gmail.com>
 <CAC3RtN97cH-OQEwsv=_Bf3-V_Gcsi_5F6fPg7nNg+DFHO14FbA@mail.gmail.com>
In-Reply-To: <CAC3RtN97cH-OQEwsv=_Bf3-V_Gcsi_5F6fPg7nNg+DFHO14FbA@mail.gmail.com>
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Wed, 23 Dec 2026 10:55:59 +0330
X-Gm-Features: Aa3M54p4GZ215X4W9QoHgGCXtKOaA75Lgbl3tIqoAkI2FimzJbgnT3T5cwUVxYM
Message-ID: <CAMuMMbq8iY+V8K4BDhN=z4Vm0ssiJu-NMUqhKo6GH8nXHx3JcQ@mail.gmail.com>
Subject: Re: [RFC BlueZ] PAwR support in BlueZ: D-Bus API or PA sockets?
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland,

Thanks for the clarification. Good to know there's no overlap with the
responder role and PAST. I'd be happy to work on those as a follow-up
to your series.

I've also extended the BlueZ emulator to test both roles. We could
coordinate on that to avoid duplicating work.

I'll rebase my changes on v2 once it's available and run the hardware
tests again with the nRF54L15 DK.

Thanks,
Kazem

On Wed, Dec 23, 2026 at 9:32=E2=80=AFAM Roland Schober
<rolandschober1968@gmail.com> wrote:
>
> Hi Kazem,
>
> thanks for trying the socket on real hardware. My series covers only
> the advertiser; the synchronized side was left for later on purpose,
> so your responder role and PAST do not overlap with it.
>
> Before the socket I tried the advertiser side of PAwR over MGMT: new
> MGMT commands for the train, its data and the subevent data, used
> from the mgmt menu of bluetoothctl, in 20 RFC rounds up to [1]. I
> withdrew it in favour of the socket. A train there was an ordinary
> advertising instance, and most review rounds found races between
> queued MGMT commands and the removal of that instance, one step
> deeper each time. With a socket the train has one owner, and its
> lifetime is the socket's.
>
> One thing to know before you build further on the socket: v2 will
> change the interface in details. struct bt_pa_params has a hidden
> padding byte today, which becomes an explicit reserved field that
> must be zero. I will mention any other change in the v2 cover letter.
>
> In BlueZ I have only pa-tester and the PAwR advertiser of the
> emulator, which I will send once the kernel series is applied. I am
> not working on a D-Bus API; that question I leave to Luiz.
>
> [1] https://lore.kernel.org/linux-bluetooth/20261211092645.139008-1-rolan=
dschober1968@gmail.com/
>
> Thanks,
> Roland
>
> Am Mi., 23. Dez. 2026 um 03:43 Uhr schrieb Kazem Firouzmandi
> <kazem.firouzmandi@gmail.com>:
> >
> > Hi Luiz and Roland,
> >
> > I built on Roland's PA socket RFC [1], added kernel support for the
> > responder role and PAST, and wired up bluetoothctl through a small
> > D-Bus API in bluetoothd.
> >
> > I tested both roles with an nRF54L15 DK passed through to QEMU/KVM.
> > From bluetoothctl I started a PAwR train and got replies from a badge.
> > Then I switched roles. The badge received the DK's replies with both
> > direct sync and PAST. For PAST I had to wait for a connection parameter
> > update to finish.
> >
> > Before I go further, would you prefer a D-Bus API for PAwR, or should
> > bluetoothctl and other applications use BTPROTO_PA directly?
> >
> > If D-Bus makes sense, would you extend LEAdvertisingManager1 and
> > LEAdvertisement1 or keep periodic advertising separate?
> >
> > Is anyone already working on this in BlueZ? I'd be happy to share my
> > prototype and coordinate the work.
> >
> > Thanks,
> > Kazem Firouzmandi
> >
> > [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rol=
andschober1968@gmail.com/
