Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798066108;
	b=HofCVl4YSjAlN3rX4GSj3BCJgPMy0qngxWRCEgUJmRdLxRF9xP7Lts+8VChOU4EJhH4F
	 uvXC99bZO5nSJRMv65vJIAFE/1YnpxvAeNqIr6Yw02bs2hzcvqnywIPjjkaiJGkKoaO6F
	 RAAQEQXiXAYD2QrC2amSrhaUXou10feRtYaXZ8lRFJpmzCRChHjzL0G9q98fLo+E7yC0w
	 m1zvExIDul08mJAsKDtFtsi3kwhYOE9Z3F7VCn9jCU252608RYU3R/JlPSCdbLhYS46+7
	 H+ii7Oly03s/Q9jso9YfYTftFAdpc+SjcK00XF78wrKdyAm7qn/YGts5hDd8l218aOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=e69H6HHYYKcKAFkBrI9YVii8igKbuGemVmpZllsj29U=;
	b=LL+V7gCsPUvRC9wwSs5kEl7QpBYFC++OV9+/+8QOJFtHsYHCf4Ytuo3cw39UsELkg6xq
	 QQxJY1ZAZTH6l8fLGB0knTd7vWHWSJg1/uqDX5vSjNv5INP9WzWexZZVkvXQE7xU2PBFx
	 qaDuRivfDgu/pFfkV8Rjion/d/hyvDmffdVTvHQvVtdsgbCVIJGn67Wzl/ozzB4rf1GRV
	 wm5qx1OB1bzG+6roKngPJZ0EmrusyYKayeFx3WYbRbZcNFhTPpx+l8s0VQH54s0hXppEM
	 ZSyqrGP9pcfGnR7X6l2PPjWX0n1RQl9mMznDDlEqJdsuWOryKnU2duordWXKsTDimUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU7rwanC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7077606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 22:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7077606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU7rwanC
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5898b2665b2so985375b6e.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 14:48:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798066106; cv=none;
        d=google.com; s=arc-20260327;
        b=q4vTU+AyWS9h41mwUi/prqDrGkvxbj/xCZW7oiQZGgCSlBJHA/FWUKiTH8YJ1lJtvT
         wMk+jur86my/FsEglNwUNsa6IGL/KLfJ1LY9QpYqZPgZx4zCb+yB0AET39lVflIZRt2D
         eUq0KqMxdrCfvgKttpy9DTC+HF21PF1ik2RFKamYnmskzi5sm0ciAbNIHt8Q17iuvG0P
         LeCHQBVNL7M4AGvDydshcm2w+gii7ODT1uUbt1TzJuf85+Nl1WfdES9Kob41MWu71gZl
         hsOCqFZu2jZlra21RpG6jCNDDKs9biIsTQEknqD2p+piowZsnalL7qenUQGOsf0wxHkn
         dttQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=e69H6HHYYKcKAFkBrI9YVii8igKbuGemVmpZllsj29U=;
        fh=ER5isRMQzvrYF0sKA/AUY+hpZz7BuzOi/04n/XAG24g=;
        b=T8i1rGqkEWP9HsFSlMKSGevUXrxGmM8wDsw91WzbrjBM26BjVzhqr50eDkmgL0v2yd
         u777P/M/f636bALaIGgFbXjTOJ+chRyRvaxZoUtXvkr9TeWCTm2YAfmhAoHmK979cRMu
         XXLK8wwwU+SkgaBvsC0lrrFnqsFK+WGu5ur7tT7+qcvbIgwkGaeFAbmw1fxIKB52aK5f
         ev1urAzOX/qAuwSB9Iqw2c27urMCt4g90FYk1xfRYV872Gz91E6M7NzSECKzPTWsic8W
         JrSCTZBWw6YEeSiq5Z9hjuD2AnpX+xy4+TMk3kGO6QdutnJWVPjPkwJuaypXzA9hrDTp
         7nSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066106; x=1798670906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e69H6HHYYKcKAFkBrI9YVii8igKbuGemVmpZllsj29U=;
        b=gU7rwanC+DZLFuNgrJqp4vBk8xOWNX0ghVDL3CAueo+SUngwVxVjhh3lbO+ymawV5V
         JgZ3FT1yiRMnp3fB0PhLCJC9fCsY2l/qfDWxpXndxpsr703HJSqVMSmNt7DEy/Xk+adf
         LL2g/nMOePz0TGzS8LnD2JzWIcptKVuJVrtV9doi8hDvIpQr9+rjsbzC05PXDDP8svHn
         yNMdcYEEWNIydqtQyOzd/g9/WlGpb89+ZnL05Gw1A466SRpPt3kL8tVi2z+w+NM1N4jY
         cTP1S/KuNl5N7ALYRf+3WD7gCzC3QwPqoYcTdS5zvWTTzmzwxABMhVRoroYJH6yo75zj
         eycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066106; x=1798670906;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e69H6HHYYKcKAFkBrI9YVii8igKbuGemVmpZllsj29U=;
        b=q5bP+1RG+v+Ga8RilY8qQEw4EO9MCr9ktnrgDJMpsjNf6M1F6pu2+uME5MFFpql6mq
         /KjeDXG20PT/y3kUzs0G75fsCxPR+zBjvJxpZtqm9tChqcBvNTRq57Vw2LzUBr2f4sS0
         ujbCsnSl58Ya/mMcSkpmRbP7tnNV4wizG8tSSSNbDZEcu6wJUDK/tJlZI9gcdo09baGv
         a1qo6M4XY5wq+1u+lxn3Xs1ZYV1CWvPmJAJLl3vTQqf2iTEEu0Ydua7A7yiF+DtLCMp+
         6Dp+p7lQuwJzD1XZmV/s0NGR5Gi5xIgErDsz48b0DdTg/e9iXX2ap1r3dLsnPjJQIigo
         y3HQ==
X-Gm-Message-State: AB4q+uFlOTYQcYidVQnoOdBFW0pxwBocS/8ad+IU7x1M9kOGf0hygKLN
	awr/KeicNer41VCU5omU17ZEYWlef3qpikYpK5YBNJB+/vPIclU0Ja+AhmGa5qpVGCZ9IPS04Cg
	gAxHHvkI6UJ/FECfAwx7uIveHcWb5BS0=
X-Gm-Gg: AZFdTZeUUdB3Sm0zOsPEN+lCA2IlU1rSfAtCXG5u7fcrTCrFrUkyWJdpagiGIroQdUZ
	LiXNEzNxRCWzCJCSupUvqgU7yXFb4vrx8bce9hh0bIvYrL83EwpcvoAJmswcdfiS7NDtb7gNY3S
	t0UkOme+6NNbzj32iJ6jDyUb3NH/A5ExKRf6O06EOj3Qv1wbTUgJgIR/IsuzzdEXrk5osChEqdB
	aLW+FJ0FbTVK7CEkr+ivA5g3DHG5BRAUaB73QS8AK1sK0vhTyu9k0D2/nd3Kt48IiTP1u1cfS+u
	4ZwpY1ztuPt1C13ia0awqi/Edzm/K6M35BD0kZfgKAYS95JzEEjtMhjvJip6Lupi8Ii3wVqQR2R
	V6LsJiOntvnuovQ4AZvuXthzNBwXFWBBfXy0qwwqsWaPdYbRqrrvKhg==
X-Received: by 2002:a05:6808:4f08:b0:587:5941:b398 with SMTP id
 5614622812f47-5899dcd0086mr6211538b6e.29.1798066106502; Wed, 23 Dec 2026
 14:48:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 23 Dec 2026 14:48:24 -0800
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAMuMMbq8iY+V8K4BDhN=z4Vm0ssiJu-NMUqhKo6GH8nXHx3JcQ@mail.gmail.com>
References: <CAMuMMbpaW4fW8of9du4qtiCQ5AumNcXZ0ijKZf6kCBhEN67Tqg@mail.gmail.com>
 <CAC3RtN97cH-OQEwsv=_Bf3-V_Gcsi_5F6fPg7nNg+DFHO14FbA@mail.gmail.com> <CAMuMMbq8iY+V8K4BDhN=z4Vm0ssiJu-NMUqhKo6GH8nXHx3JcQ@mail.gmail.com>
From: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Date: Wed, 23 Dec 2026 14:48:24 -0800
X-Gm-Features: Aa3M54rGOguPb4j3GLjE2Iny89hEBAb0s0SUBo2oasjs8llwCYhzAE2vB7rb2qo
Message-ID: <CAMuMMbpbbmu+0d-sMPdTmDM6330GT+SzF-6DAqPdvuO2ZuQhQQ@mail.gmail.com>
Subject: Re: [RFC BlueZ] PAwR support in BlueZ: D-Bus API or PA sockets?
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland, Luiz,

I've now rebased the responder and PAST implementation on top of
Roland's v2 series and repeated the hardware tests with two nRF54L15
devices. Both direct synchronization and PAST are working.

The responder follows the same socket model as the advertiser.
Applications receive periodic advertising reports through recvmsg()
and submit event-specific responses through sendmsg().

Before preparing a follow-up RFC, I'd appreciate your thoughts on a
few design questions.

Kernel

- Does extending BTPROTO_PA to use connect() with the advertiser's
  address, address type and Advertising SID for direct synchronization
  make sense?
- Should each socket own a single synchronization for its lifetime?
- How should incoming PAST synchronizations be associated with a socket?
- Should subevent selection use setsockopt()?
- Should response metadata (event counter, request subevent, response
  subevent and response slot) be passed as part of the message or as
  ancillary data?

BlueZ

I initially experimented with two response modes in bluetoothd, once
and repeat, allowing applications to preconfigure a payload for the
next or every matching report.

I've since removed both modes to follow the event-driven socket model
and leave response policy to the application.

For comparison, I measured the latency from receiving an HCI periodic
advertising report to submitting the corresponding HCI response
command using btmon timestamps.

Response path                   Median    P95     Max (ms)
----------------------------------------------------------
Cached in bluetoothd             0.305   0.558   0.732
Application via D-Bus            0.778   1.109   2.002

Both measurements used direct synchronization with a 50 ms response
slot delay and 4 ms slot spacing. The application round trip added
approximately 0.47 ms of median latency.

Luiz, given these measurements, what are your thoughts on exposing
PAwR through D-Bus versus having applications use BTPROTO_PA directly?

Would you prefer a follow-up RFC for responder support and PAST based
on the current v2 series, or should I wait until the advertiser-side
API has settled?

Thanks,
Kazem Firouzmandi

On Wed, 23 Dec 2026 10:55:59 +0330, Kazem Firouzmandi
<kazem.firouzmandi@gmail.com> wrote:
> Hi Roland,
>
> Thanks for the clarification. Good to know there's no overlap with the
> responder role and PAST. I'd be happy to work on those as a follow-up
> to your series.
>
> I've also extended the BlueZ emulator to test both roles. We could
> coordinate on that to avoid duplicating work.
>
> I'll rebase my changes on v2 once it's available and run the hardware
> tests again with the nRF54L15 DK.
>
> Thanks,
> Kazem
>
> On Wed, Dec 23, 2026 at 9:32=E2=80=AFAM Roland Schober
> <rolandschober1968@gmail.com> wrote:
> >
> > Hi Kazem,
> >
> > thanks for trying the socket on real hardware. My series covers only
> > the advertiser; the synchronized side was left for later on purpose,
> > so your responder role and PAST do not overlap with it.
> >
> > Before the socket I tried the advertiser side of PAwR over MGMT: new
> > MGMT commands for the train, its data and the subevent data, used
> > from the mgmt menu of bluetoothctl, in 20 RFC rounds up to [1]. I
> > withdrew it in favour of the socket. A train there was an ordinary
> > advertising instance, and most review rounds found races between
> > queued MGMT commands and the removal of that instance, one step
> > deeper each time. With a socket the train has one owner, and its
> > lifetime is the socket's.
> >
> > One thing to know before you build further on the socket: v2 will
> > change the interface in details. struct bt_pa_params has a hidden
> > padding byte today, which becomes an explicit reserved field that
> > must be zero. I will mention any other change in the v2 cover letter.
> >
> > In BlueZ I have only pa-tester and the PAwR advertiser of the
> > emulator, which I will send once the kernel series is applied. I am
> > not working on a D-Bus API; that question I leave to Luiz.
> >
> > [1] https://lore.kernel.org/linux-bluetooth/20261211092645.139008-1-rol=
andschober1968@gmail.com/
> >
> > Thanks,
> > Roland
> >
> > Am Mi., 23. Dez. 2026 um 03:43 Uhr schrieb Kazem Firouzmandi
> > <kazem.firouzmandi@gmail.com>:
> > >
> > > Hi Luiz and Roland,
> > >
> > > I built on Roland's PA socket RFC [1], added kernel support for the
> > > responder role and PAST, and wired up bluetoothctl through a small
> > > D-Bus API in bluetoothd.
> > >
> > > I tested both roles with an nRF54L15 DK passed through to QEMU/KVM.
> > > From bluetoothctl I started a PAwR train and got replies from a badge=
.
> > > Then I switched roles. The badge received the DK's replies with both
> > > direct sync and PAST. For PAST I had to wait for a connection paramet=
er
> > > update to finish.
> > >
> > > Before I go further, would you prefer a D-Bus API for PAwR, or should
> > > bluetoothctl and other applications use BTPROTO_PA directly?
> > >
> > > If D-Bus makes sense, would you extend LEAdvertisingManager1 and
> > > LEAdvertisement1 or keep periodic advertising separate?
> > >
> > > Is anyone already working on this in BlueZ? I'd be happy to share my
> > > prototype and coordinate the work.
> > >
> > > Thanks,
> > > Kazem Firouzmandi
> > >
> > > [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-r=
olandschober1968@gmail.com/
