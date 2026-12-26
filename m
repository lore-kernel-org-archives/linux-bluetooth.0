Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798279835;
	b=KKWWyhsF8tgwRBpiMBhuG9PmrTXdlbcTvaNzUI8VUHjpuDlcn2+k1PMWMndhdShLsJi6
	 Hu4NDbcjel7mXav3/Y4eX06LW2U5EKIh4gFou/5Ns628YPkeJ4qzi7IpomGVkTUXPTPit
	 1kC/LpT84hz0U3rX1EcOdvCw4OiXndV2JXTU3FnpXmGRsmz+AQtA81D47Z6klC/mUe5uM
	 4bg9zCIakRxA2zm8Ew95TT5jEhRkELyqb080UcSZE2Gk7a6zMR/IuOfDeqsvP65mutIFj
	 ZjoXsouhXP1UBEXkBz+KXYqmQbqHWg0UZ+/oyxMLx6dA9J4KId4CTf7yZNixnivYn/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=VkZtPFMZnl1QA/h64fJteuQVsn929pDt+Om83ZpZR6k=;
	b=y2zEW+CTSoQzkeUt+zKeOzfaeNDDFl6TVZ6GsMIHoHF3FOC1TfMJjMPiJ24MLaa2P/yH
	 FWy5UO6DkMDtxRlFrXDuW6dPZmB3tnyGPOZVh71jI163/9EzGGykb0t9wkr4CdfvkgA6N
	 l8+VSDvSwnhRRqdYAk/phbBVFYai4/bAleC1jbt27t+H1KssSctc2T5OuEEUq44KbLPsc
	 OLfmmYdEmNWnWwwQk3ehggvlKtwHv8qNI0FIzMmElkgsddr0M32k4bCeqYb9BtbLCwgLr
	 yFqfKrkIM9gUxqtCfW12H7mSaAt5q0SSsRnrAjZrFnlNEztORvaweIUG+WV5qZ38ApQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OA2GTZiu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E802606A33D
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 10:10:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E802606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OA2GTZiu
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56bda4b531so56317766b.3
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 02:10:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798279834; cv=none;
        d=google.com; s=arc-20260327;
        b=L553XSPcStHFEtpU5ohW6XkTWGop/Xyw6UdUCxWzsTzWyyPuEqauMc9LM4UXKehFhj
         mEYkAYHIWtQa44qmq4HwR+0fGtdAYWsHKbYCTtZ8f3no/Wr0YP/Rmjm4V1a+tPY9ZCwa
         65Tzrb6XFmMgY0igFK6nDla8h3WDCBzm3IEUhYM3+LM9VXNBxy1Nmh8trG5h0BIY5rOI
         /sXwoYgM0r9MQQLWFsujw0TMcGCsur8D8EwsDldDUbBANRWO0v1swcRzPUal6fjJYL70
         Rv8qpLIHSpwe2r8wZlkeYOVrQw7mgZE47lW5zB9YoXhGapWPW9ZtWszhxkToCgx7oqGo
         QZtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VkZtPFMZnl1QA/h64fJteuQVsn929pDt+Om83ZpZR6k=;
        fh=dWK38Cy3je6E8t5ZaEaJ1Js7WlAwXtxfXK408XeUZL8=;
        b=FFLsGADl+/rUwcTm3Xls5pdL1tAY7TE6OPTKxjPsImYCCifAMxvvMccF+2BeDQ7Frw
         AUKr9rqhsHzmRfOKUmmoG7EorKVwQN2ldrN8vrbu3OSHp/+GhPB6HCowAshluWAcWXmz
         mP58yP1Z2VVyc6tDuhrUHXWvN2MKOCTcr+uSWi0xwn0c+UecDiw09pjPeEG3WD/bX+1a
         p8q9Qf0ByNSNRDbFDbM9aDwhovtb+KTWf3nkb0EuM4UJduS2do6MNeIa32jmRWpsvwAz
         +Sy/0A1ullGQVg0oudx5szzN6iQYu/XlIirsJqAqUzTE90mNBJNH1qaIWB637pzA7HNw
         aPEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798279834; x=1798884634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkZtPFMZnl1QA/h64fJteuQVsn929pDt+Om83ZpZR6k=;
        b=OA2GTZiuWIg6MrK2+YpQzaRhDRzVRZMcfhel7H0cYxEUGnMC5x95ePpzwynLFiZU80
         tS+x8hb5Oj8hl+11R3o/HEhdThWtjgPi6/4aalPqg5s22kmup1+w3N19gbvn6FHKix+7
         CsMUPjV6CtT/kYTx4oj4dmt2O6EWRx2einw0FXrAJ8MIY8qudknzZLNd1Vx6r+foN1ch
         SvB/4xugGjBdGVa4Jsp1+QhiqzoPddnrMe0On0dKidReXfX5GjPri0O+4frhV+5sOeKN
         LgcemrIDiIeLV4DyT8QuFjVRS+vIdYI5K7qoyY7LembHW14h3//rd0wdaAAIBDvaygA4
         5SMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798279834; x=1798884634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VkZtPFMZnl1QA/h64fJteuQVsn929pDt+Om83ZpZR6k=;
        b=ZrixGvi7o4QkbkrdwemedUeqBSSfHDxio9YPqYRs+fnlvLEN4fFVXOyOu0LTFwCTB9
         6sLFmZgo1D9plWDhh0cjd49KKgbKI3f6SiGEl8wJhoTHrdRL8LDbFNMEON4/M/8lM/Z6
         aM+BnNovwM2AHnjACNvWrzurFjgO+iIMAmaX73/4VP9BY49Zh4qTbprCAI+1/v2iIES8
         GSKzct/7Dyqp6vcHZogdmddjP9TnHME6c6/UixpdBUrf05qrstwVlfMIcZMtKmZwzw2F
         75ZUwjBRCJH2qkHEnNY7xt7SrXhYiV0R6ONxgc5sYgl6DQO1Otjy4GISFzz2wltRUEgi
         S0Sw==
X-Gm-Message-State: AB4q+uHCDKUQq2ZoRGt9wVWqAdAODzXmZSq7ciXQiMjj8HIvqswjdg5w
	EwmGPVio4ep06nkON7kHDFF1hPWhtCA4Fc52ch3CVCEMuvIM25BoiA7XyKT12rwbqL/f4ehlIFw
	riqJZNs2XahbnptH+I2N4JDuamkje7Ck=
X-Gm-Gg: AZFdTZfE3EkXwH8dAiau7La4ttxFrUSeU4S1tuUwTgsiyndizvbmYQn+pemqL+b0hhx
	b1UTmK9LY69az5FZLPD/ybrXI+qKcyQH6bEzQEm7SI6Jz0aNjR7NBz8LoeXL5KykBKAiZYpeMRs
	sxAILsBHrmA8IJR+5jUEFHIOeuYaugSUS0PqYjpRdOE+fGq3FTaknPThLXz5+4GiHTAUDUfllT4
	S8a3IuaH7zvOf4ftpcBcO9iCm4MsCuMxdi6UXpBPc87y0oNtfiD8vZJ8X2lA4dl3slwMuD5OmL9
	f9zM7Hnz0dx73kecJEYEzmjjmuo9bUsT8te4UazfLM650bVQ/glepFIfbwBltpWNwEqHpbW6STH
	VyfDe5xvcqg0eW5pdDxgC74nAsC+M3MpXl3oKOnqw1U+iFy/24JibLCFudvnA/HjMvKsYIUfNHQ
	wBQASTue1N1z9HxB0=
X-Received: by 2002:a17:906:2747:b0:c56:2fc8:4fd0 with SMTP id
 a640c23a62f3a-c59ea818c9emr953348066b.4.1798279833467; Sat, 26 Dec 2026
 02:10:33 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223124020.355308-1-rolandschober1968@gmail.com> <CAMuMMbpn1oqRLYhUu19zNbzrhVktp5Yjp6xrNcXR31S7yD+qAg@mail.gmail.com>
In-Reply-To: <CAMuMMbpn1oqRLYhUu19zNbzrhVktp5Yjp6xrNcXR31S7yD+qAg@mail.gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Sat, 26 Dec 2026 11:10:21 +0100
X-Gm-Features: Aa3M54qpcR_B2Qr81fKyBY7AoblXN6dn3otSggpij9OI3dvcWjwgnD8M7mks0kE
Message-ID: <CAC3RtN9d1J8vgdVeuUti3C9tGkXu+GCdL=3uUxEWXyqB_RF6Cg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 0/6] Bluetooth: PA: Periodic advertising sockets
To: Kazem Firouzmandi <kazem.firouzmandi@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kazem,

thanks for the runs and for the numbers, and sorry for the late answer.

> Would it be worth documenting that close() can discard a queued send?

Yes. What you saw is intended: close() ends the train at once and
does not wait for a message which is still queued. The removal of the
set is queued right behind that message, so its command would hardly
have put the data on air either. An application which wants its last
data sent keeps the socket open until then.

The message of patch 5 said that a message whose train ends before it
is sent is dropped, but not that close() is such an end. v3 [1] says
so, there and in the comment of pa_sock_sendmsg(), and its cover letter
names your report.

Two things change for your client with v3: connect() needs
CAP_NET_ADMIN, and recvmsg() fails with -ENOTCONN until the train has
started. The structures are those of v2, and v4 will not change them.

[1] https://lore.kernel.org/linux-bluetooth/20261225121533.2049115-1-rolandschober1968@gmail.com/

Thanks,
Roland

Am Mi., 23. Dez. 2026 um 23:12 Uhr schrieb Kazem Firouzmandi
<kazem.firouzmandi@gmail.com>:
>
> Hi Roland,
>
> I tested all six v2 patches on bluetooth-next 0c7c851510a2 (Linux
> 7.3.0+, x86-64 KVM), with no other kernel changes. I used BlueZ
> 5.88 at fc302ab6774c and a small BTPROTO_PA client that enables
> the experimental UUID directly via mgmt.
>
> The advertiser was an nRF54L15 DK over H4 at 1 Mbaud, running
> Nordic's SoftDevice Controller with nRF Connect SDK v3.4.3
> (Zephyr 4.4.2, HCI/LMP 0x11, revision/subversion 0x30cd).
> The responder was a second physical nRF54L15.
>
> Both 60-second PAwR runs used SID 1, four subevents 50 ms apart,
> 10 ms response slot delay, 4 ms spacing and four slots. I supplied
> data for subevent 3 on request. The socket and btmon agreed on
> the complete 27-byte replies in subevent 3, slot 3:
>
>   Interval    Replies    Time to first reply
>     200 ms        214                14.37 s
>     400 ms         79                27.37 s
>
> These are counts from one run each, including acquisition time.
> All 300 and 150 LE Set Periodic Advertising Subevent Data commands
> respectively completed with status 0.
>
> One close() detail came up in both runs. I stopped after answering
> the last data request and closed immediately. send() succeeded
> 301/151 times, but the trace showed 300/150 commands. The last
> request was followed directly by LE Set Periodic Advertising
> Enable (disable). This looks consistent with pa_subevent_data_sync()
> skipping queued work once the train stops. Would it be worth
> documenting that close() can discard a queued send?
>
> Plain PA data worked and recv() returned EOPNOTSUPP. A second
> train returned EBUSY, and a nonzero reserved byte and out-of-range
> subevent each returned EINVAL. I could start a new SID after close.
> Powering off with a train active gave SO_ERROR = ECONNRESET.
> On close and power-off, btmon showed periodic advertising disabled
> before extended advertising was disabled and the set removed.
>
> With unmodified mgmt-tester, 529/531 passed. Only the two Read Exp
> Feature cases failed, as you noted.
>
> Thanks,
> Kazem Firouzmandi
>
> On Wed, 23 Dec 2026 13:40:14 +0100, Roland Schober
> <rolandschober1968@gmail.com> wrote:
> > Hi Luiz,
> >
> > this is v2 of the socket for periodic advertising [1], with the
> > findings of Sashiko on v1. BTPROTO_PA, advertiser side only, plain
> > periodic advertising and Periodic Advertising with Responses (PAwR).
> > A socket is one train:
> >
> >   bind()        controller and advertising SID
> >   setsockopt()  BT_PA_PARAMS, BT_PA_ADV_DATA
> >   connect()     to BDADDR_ANY: start the train
> >   sendmsg()     periodic advertising data, or with PAwR subevent data
> >   recvmsg()     with PAwR: subevent data requests, response reports
> >   close()       end the train
> >
> > One train per controller, and nothing else advertises while it runs.
> > Suspend, power off, Set Low Energy off and the close of the controller
> > end it with an error on the socket.
> >
> >  1    The fix sent on 27 November [2].
> >  2    The HCI definitions of PAwR.
> >  3    The socket: start and end of a train.
> >  4    The exclusion of other advertising while a train runs.
> >  5    sendmsg() for the periodic advertising data.
> >  6    PAwR.
> >
> > Changes since v1:
> >  - The train has no PA_LINK anymore, and patch 3 of v1, a PA_LINK
> >    without ISO buffers, is gone. Through the connection the end of a
> >    train was queued, and ran after the controller was suspended or
> >    closed. Suspend, power off, Set Low Energy off and the close of the
> >    controller now end the train themselves, before they go on.
> >  - The advertising set of the train is added when the start runs,
> >    after what was queued before connect(). A queued mesh transmission
> >    keeps a train off as well.
> >  - The stack does not restart advertising next to a train after a
> >    disconnection, a scan or Set Connectable, and a disconnection does
> >    not make another instance the current one. A set which cannot be
> >    resumed ends the train.
> >  - sendmsg() queues one message of a socket at a time and reads the
> >    number of subevents once. Without subevents, recvmsg() fails with
> >    -EOPNOTSUPP instead of blocking.
> >  - struct bt_pa_params has a reserved octet instead of padding. The
> >    fields of the subevents are 0 without subevents.
> >  - On a controller with one advertising set, the start writes the data
> >    of the set even if the socket has none.
> >  - Patch 1 disables periodic advertising before the set, and for any
> >    number of sets.
> >  - Set Experimental Feature reports a failed registration.
> >
> > Tested with pa-tester, a BlueZ tester which I will send once the
> > socket is applied; until then, two Read Exp Feature cases of
> > mgmt-tester fail, as the list has one more UUID. Also tested with the
> > other testers, with a simulated Nordic controller, and with an
> > nRF52840 as the controller and an ESP32-C6 as the PAwR responder.
> >
> > [1] https://lore.kernel.org/linux-bluetooth/20261222140718.653612-1-rolandschober1968@gmail.com/
> > [2] https://lore.kernel.org/linux-bluetooth/20261127213437.121157-1-rolandschober1968@gmail.com/
> >
> > Thanks,
> > Roland
> >
> > Roland Schober (6):
> >   Bluetooth: hci_sync: Disable PA before removing an advertising set
> >   Bluetooth: hci: Add Periodic Advertising with Responses definitions
> >   Bluetooth: PA: Add periodic advertising sockets
> >   Bluetooth: Keep other advertising off the train of a PA socket
> >   Bluetooth: PA: Set the periodic advertising data with sendmsg()
> >   Bluetooth: PA: Add Periodic Advertising with Responses
> >
> >  include/net/bluetooth/bluetooth.h |  37 +-
> >  include/net/bluetooth/hci.h       |  59 ++
> >  include/net/bluetooth/hci_core.h  |  13 +
> >  include/net/bluetooth/hci_sync.h  |   6 +
> >  include/net/bluetooth/pa.h        |  59 ++
> >  net/bluetooth/Makefile            |   2 +-
> >  net/bluetooth/af_bluetooth.c      |   4 +
> >  net/bluetooth/hci_conn.c          |   7 +
> >  net/bluetooth/hci_event.c         |  68 ++-
> >  net/bluetooth/hci_sync.c          | 144 ++++-
> >  net/bluetooth/mgmt.c              | 107 +++-
> >  net/bluetooth/pa.c                | 939 ++++++++++++++++++++++++++++++
> >  12 files changed, 1427 insertions(+), 18 deletions(-)
> >  create mode 100644 include/net/bluetooth/pa.h
> >  create mode 100644 net/bluetooth/pa.c
> >
> > --
> > 2.47.3
