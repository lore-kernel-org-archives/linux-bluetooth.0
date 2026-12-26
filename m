Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798279908;
	b=uhf0Suora8E7EtFrj9+KMrx9W//VooxnrVEiCrEmnHzvTjz3KCqAIMzAV1LIBDelIYkX
	 pjDj3UKLjnftQ9KzjPp6sRLVf/BaxjJ9mCM8hXYr3765CyqgFs2Fv7IKq2DHrrPAUs5Xj
	 dOvcxOufdzh3EF0gwAKtQImCg4Jh3lpyniQYKntJ52wyoGeVLZ7mKOiKblxeY/OcT5s9X
	 7o2gc4flbW44yQt2wMlK8yNRbdd6jB+zc8vh8OO0x+qf6xU1d8LPF8iIRyXqpOMlIZU4V
	 FDnoAZV7mILwKwrnFIWbimt4qPSRfB81g3lvXLEgoWRriuKuZVaK/4O3LmlQ2bMkNAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qhQuDseO8/FGEpPeuixi1lQuxZctKeVotbqJCi9hcq4=;
	b=F3900JC/wswMAkd5hkRcaCkvf0OigS2Acdr5u7mo7v7BxvaixXZW3Mkg6zeE9jAgN+v/
	 N6l9OODuX4ucL78Dz+1ieaaXO9pp55r6EcxScKvOnotjMIUiHIQ/QoRvk7K/OroXIHcQE
	 xlc0zvEo5PfGQLCbKEZVkJsiaGG3YUHOCLTfaKOEmOBUsSZVq2W7ufCURzgvgWdujY7F5
	 o2FF3HgviojdPp6U7YA3agJ5UdiCMqwHSbPDlCA1ZzXFa8yKJc3lh3j5TTU4+NKVtWxCY
	 gjIGblr9jgrzRWbowNhYEhX44BfQy6cFL9phyaTKSpFpv9cRIWPM7S3M1UdzXJeKxmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5qXuno2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD475606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 10:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD475606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5qXuno2
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5762fa2940so25212466b.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 02:11:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798279906; cv=none;
        d=google.com; s=arc-20260327;
        b=g0PKVRR8btuOYZzo6Fr+fxKbvOPbMGrGTzI0esupXQItG5dxgKyyAFBsvxyPmi9fnU
         Sjso4gNn/hmFPKOC6WIOEyszIGw/kh+xy6orzqOUAM2F6MLjUgamxlnCM4gCeTS7fTWZ
         4b18XcOnGzlXhouxnieCLSrfb4+C98UGp2bj36Y/X7IHjmOyV3r0ytW2TTi8lVyFV6EF
         zbeShqxC95otFPHTC+4t8LU3eui3327AddOWQC/c3J6LwrUWcl4wWX1QjtXxwGu4i92w
         /s3JdvVW1iFYNzw0gF19XtF6EvHTW3ZiQP+MNOMmM0ow4xKRsY2fvCm3juAbutrq3wO8
         5BVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qhQuDseO8/FGEpPeuixi1lQuxZctKeVotbqJCi9hcq4=;
        fh=3tFj/yq0bPDW1mU5QrQG1xuACd8nDcp/PXkiluOLKLQ=;
        b=YP10Mb+RjW8+cWxYmxLKyxDSdwzvLtY1ppmfyToJvJsyZ/r1S3L7W0PqIGxxMR25/R
         8tDlVgAGCbG87m7HjOK+w/inqgRhwR+yPVj9YOPkCIB5qRFwYdprzDw/pBXPEXdqC5po
         6a63DmbfIk1wswqXmImZYcRQx9HZdCZIsaSjNRKixmytuOEAXMhHaOl2pZxw1kn1wknm
         dYjrG2DnQZFgRvcQ5mNnBYm+FB9XXV+CUUbx2La0qNtFEdIHdK8eMY6gRpBaHCFPf7a7
         FmSIGMvgfZcVLq3h5fMU/x0/HornWKdZyGf0v2Y2rhs5H3f44+0vx79iiFyPuPfT7y+Z
         JhTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798279906; x=1798884706; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qhQuDseO8/FGEpPeuixi1lQuxZctKeVotbqJCi9hcq4=;
        b=a5qXuno2I7i06bRJLUcmzqCSBn7fD9ah06YZCmc57bEWTFSNN4dHtHgDeN70VBOqDm
         A1BPF79FhQc42ilPifi5Ehinbd8jnwCzG7A/BmE4Tv4afVFHSoq9DAfyk3CwA4DzhfmY
         myydW/NY3UVeneuSygxEx1dsmw+rJ1dN3+wxHa5YaJZ9LMQ5yYmjnGICak+xcLthZTk9
         jB5fR5Gvy+CfIKWhHrt9EFxrWjwFCRmZNgZEVhcMTFkXviscPJidE7M2nxYcOSeuYFjA
         oA8v+7ie23X+birDshbL3PFQhLVFKD0t9q+EbVWoaQh2hLLMy6fnWw2rvcE3GMiUItmA
         ofhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798279906; x=1798884706;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhQuDseO8/FGEpPeuixi1lQuxZctKeVotbqJCi9hcq4=;
        b=jtG/2/mEJoLmdgP/E2RayIgvaoMBtCDmhUzAgm1I+kxTLnpp2G0unutB+O0p0SpoUK
         dKYHmwsMflWVQ/2OcE7JowEFb0M1a6IytB7wREqLyIkeNt4OheZ4nmPSzJwy5hl1tdQW
         zNcuf+QdFr6/qeixCEVdHsr84BRmYAll3QlLW06N75ZI1g/OZtuDZqinLhVtzG1fb6lt
         eSuKjc57juqm4+a2MuY1mMbwWytKV7vt/7u4kA9hczApbc072LPWOy57hStn7nOGhywH
         D+9SjAClK7QxUCXXYOZz4jNBBhyk9BxOvR17P9hIK8p5m5SZy3vrBnRlTRhDQgXUVZ39
         nhNg==
X-Gm-Message-State: AB4q+uEmN43qw8m/6A8XgUu/6eoixn5KP2GhHS4G8kmhx7sfmxnEmVoE
	ZI9zzt0IyBlvWGK6xUrt+xifRyFofzHZAAJhYBb+PccGMHYet3h3tK5W3uhlSvS+dKKw2FfqrAp
	1+3gopZcLSC7RuFzVk4slfvzQeTrqbDfvpGxZ
X-Gm-Gg: AZFdTZcIC35Ih3hKid1UxZpJdxyEbyexBMqM8RsCjF2Anmp2Og/Iuh1fFIv5KrEhnhJ
	0gKItE+Z3It3fvHwhWDZ/rsbDfRtITVhOSHyoJdf8rN/kATgZWi000ZBfkoHOXBMvNKb+B0i+bJ
	cd1dYMe//Tylz1elkR606YbXDETfbZZLGFWhGXW0HYD+x5XFxqecsdwy4vTujzuDJ3EzioU4S3V
	K8mPZRAwpb3sKC3lh23Y/PMZ9FN07F2Kdkuw5IPArTajVH02I9Hqm3SYrvlznyndidx71878bxD
	rqsr6645f08ZDQllIINl+KCtjQBOlKMpMlHjSoOp8w8arC82YbndkcKOKKDJXtM7ZuX/ZmfdWZs
	SMLSnRA2vqZj5u/W1kKS5IzFvO7yT5Xrd+OJPbQUT8UlG3xdAxW39MKOBjM15jAzBnhRfya7/AI
	BhmPOiXGpy8ce7Svg=
X-Received: by 2002:a17:906:2309:b0:c55:791f:fe45 with SMTP id
 a640c23a62f3a-c59ea80536bmr849720066b.2.1798279906083; Sat, 26 Dec 2026
 02:11:46 -0800 (PST)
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
 <CAMuMMbq8iY+V8K4BDhN=z4Vm0ssiJu-NMUqhKo6GH8nXHx3JcQ@mail.gmail.com> <CAMuMMbpbbmu+0d-sMPdTmDM6330GT+SzF-6DAqPdvuO2ZuQhQQ@mail.gmail.com>
In-Reply-To: <CAMuMMbpbbmu+0d-sMPdTmDM6330GT+SzF-6DAqPdvuO2ZuQhQQ@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Sat, 26 Dec 2026 11:11:35 +0100
X-Gm-Features: Aa3M54rasXW94776Lp-lJFe-3L9YVmkhrymJdHBiDk_6IAZHwsHsNY_lMgHB2Lw
Message-ID: <CAC3RtN_+DmkbexWAyixA_x18U+BXN+kXihM8bDki2hu7iM-Y6Q@mail.gmail.com>
Subject: Re: [RFC BlueZ] PAwR support in BlueZ: D-Bus API or PA sockets?
To: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kazem,

my view on the kernel questions, as far as the advertiser side says
something about them. The decisions are Luiz's.

> - Does extending BTPROTO_PA to use connect() with the advertiser's
>   address, address type and Advertising SID for direct synchronization
>   make sense?

Yes, the socket is shaped for it: struct sockaddr_pa has the address,
its type and the SID, and connect() to an address other than
BDADDR_ANY fails with -EOPNOTSUPP today, to keep it free for the sync.

> - Should each socket own a single synchronization for its lifetime?

I would say so, as on the advertiser: a socket is one train there, and
after the end of the train the socket is closed for good.

> - How should incoming PAST synchronizations be associated with a socket?

The ISO socket has that case: iso_connect_ind() matches LE PAST
Received against its listening sockets, by the address and the SID. A
PA socket which listens could take a transferred sync the same way.
What I do not know is how the two share the events: LE PA Sync
Established, LE PAST Received and the reports go to ISO today, with a
PA_LINK connection for each sync.

> - Should subevent selection use setsockopt()?

An option fits, as for the parameters of the advertiser. There it can
only be set before connect(), and connect() runs one function which
undoes everything if a step fails. On the sync side the application
may know its subevents only once it sees the train, so the option may
have to be settable on a connected socket, which the advertiser does
not need.

> - Should response metadata (event counter, request subevent, response
>   subevent and response slot) be passed as part of the message or as
>   ancillary data?

On the advertiser it is part of the message: recvmsg() returns one
octet with the type and then the parameters of the LE event without
its handle, and sendmsg() takes the parameters of LE Set Periodic
Advertising Subevent Data without the handle. One response report
has several responses, each with its own slot and status, which does
not fit ancillary data well. I would keep the request event, the
subevents and the slot of a response in its message for the same
reason: both sides then read as their HCI parameters do.

The D-Bus question I leave to Luiz, as before.

> Would you prefer a follow-up RFC for responder support and PAST based
> on the current v2 series, or should I wait until the advertiser-side
> API has settled?

v3 is out [1], and a v4 follows for the findings of Sashiko on it. The
interface has been the same since v2, except that connect() needs
CAP_NET_ADMIN and recvmsg() fails with -ENOTCONN until the train has
started, and v4 does not change it. The code below it still moves,
mostly in hci_sync.c and where a train ends, so I would base on the
latest version. Whether the RFC comes before or after the advertiser
is applied is up to Luiz.

[1] https://lore.kernel.org/linux-bluetooth/20261225121533.2049115-1-roland=
schober1968@gmail.com/

Thanks,
Roland

Am Mi., 23. Dez. 2026 um 23:48 Uhr schrieb Kazem Firouzmandi
<kazem.firouzmandi@gmail.com>:
>
> Hi Roland, Luiz,
>
> I've now rebased the responder and PAST implementation on top of
> Roland's v2 series and repeated the hardware tests with two nRF54L15
> devices. Both direct synchronization and PAST are working.
>
> The responder follows the same socket model as the advertiser.
> Applications receive periodic advertising reports through recvmsg()
> and submit event-specific responses through sendmsg().
>
> Before preparing a follow-up RFC, I'd appreciate your thoughts on a
> few design questions.
>
> Kernel
>
> - Does extending BTPROTO_PA to use connect() with the advertiser's
>   address, address type and Advertising SID for direct synchronization
>   make sense?
> - Should each socket own a single synchronization for its lifetime?
> - How should incoming PAST synchronizations be associated with a socket?
> - Should subevent selection use setsockopt()?
> - Should response metadata (event counter, request subevent, response
>   subevent and response slot) be passed as part of the message or as
>   ancillary data?
>
> BlueZ
>
> I initially experimented with two response modes in bluetoothd, once
> and repeat, allowing applications to preconfigure a payload for the
> next or every matching report.
>
> I've since removed both modes to follow the event-driven socket model
> and leave response policy to the application.
>
> For comparison, I measured the latency from receiving an HCI periodic
> advertising report to submitting the corresponding HCI response
> command using btmon timestamps.
>
> Response path                   Median    P95     Max (ms)
> ----------------------------------------------------------
> Cached in bluetoothd             0.305   0.558   0.732
> Application via D-Bus            0.778   1.109   2.002
>
> Both measurements used direct synchronization with a 50 ms response
> slot delay and 4 ms slot spacing. The application round trip added
> approximately 0.47 ms of median latency.
>
> Luiz, given these measurements, what are your thoughts on exposing
> PAwR through D-Bus versus having applications use BTPROTO_PA directly?
>
> Would you prefer a follow-up RFC for responder support and PAST based
> on the current v2 series, or should I wait until the advertiser-side
> API has settled?
>
> Thanks,
> Kazem Firouzmandi
>
> On Wed, 23 Dec 2026 10:55:59 +0330, Kazem Firouzmandi
> <kazem.firouzmandi@gmail.com> wrote:
> > Hi Roland,
> >
> > Thanks for the clarification. Good to know there's no overlap with the
> > responder role and PAST. I'd be happy to work on those as a follow-up
> > to your series.
> >
> > I've also extended the BlueZ emulator to test both roles. We could
> > coordinate on that to avoid duplicating work.
> >
> > I'll rebase my changes on v2 once it's available and run the hardware
> > tests again with the nRF54L15 DK.
> >
> > Thanks,
> > Kazem
> >
> > On Wed, Dec 23, 2026 at 9:32=E2=80=AFAM Roland Schober
> > <rolandschober1968@gmail.com> wrote:
> > >
> > > Hi Kazem,
> > >
> > > thanks for trying the socket on real hardware. My series covers only
> > > the advertiser; the synchronized side was left for later on purpose,
> > > so your responder role and PAST do not overlap with it.
> > >
> > > Before the socket I tried the advertiser side of PAwR over MGMT: new
> > > MGMT commands for the train, its data and the subevent data, used
> > > from the mgmt menu of bluetoothctl, in 20 RFC rounds up to [1]. I
> > > withdrew it in favour of the socket. A train there was an ordinary
> > > advertising instance, and most review rounds found races between
> > > queued MGMT commands and the removal of that instance, one step
> > > deeper each time. With a socket the train has one owner, and its
> > > lifetime is the socket's.
> > >
> > > One thing to know before you build further on the socket: v2 will
> > > change the interface in details. struct bt_pa_params has a hidden
> > > padding byte today, which becomes an explicit reserved field that
> > > must be zero. I will mention any other change in the v2 cover letter.
> > >
> > > In BlueZ I have only pa-tester and the PAwR advertiser of the
> > > emulator, which I will send once the kernel series is applied. I am
> > > not working on a D-Bus API; that question I leave to Luiz.
> > >
> > > [1] https://lore.kernel.org/linux-bluetooth/20261211092645.139008-1-r=
olandschober1968@gmail.com/
> > >
> > > Thanks,
> > > Roland
> > >
> > > Am Mi., 23. Dez. 2026 um 03:43 Uhr schrieb Kazem Firouzmandi
> > > <kazem.firouzmandi@gmail.com>:
> > > >
> > > > Hi Luiz and Roland,
> > > >
> > > > I built on Roland's PA socket RFC [1], added kernel support for the
> > > > responder role and PAST, and wired up bluetoothctl through a small
> > > > D-Bus API in bluetoothd.
> > > >
> > > > I tested both roles with an nRF54L15 DK passed through to QEMU/KVM.
> > > > From bluetoothctl I started a PAwR train and got replies from a bad=
ge.
> > > > Then I switched roles. The badge received the DK's replies with bot=
h
> > > > direct sync and PAST. For PAST I had to wait for a connection param=
eter
> > > > update to finish.
> > > >
> > > > Before I go further, would you prefer a D-Bus API for PAwR, or shou=
ld
> > > > bluetoothctl and other applications use BTPROTO_PA directly?
> > > >
> > > > If D-Bus makes sense, would you extend LEAdvertisingManager1 and
> > > > LEAdvertisement1 or keep periodic advertising separate?
> > > >
> > > > Is anyone already working on this in BlueZ? I'd be happy to share m=
y
> > > > prototype and coordinate the work.
> > > >
> > > > Thanks,
> > > > Kazem Firouzmandi
> > > >
> > > > [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1=
-rolandschober1968@gmail.com/
