Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796674855;
	b=YuowhHJX/zaZNwubMDL9gQulosjfB4/q9PkuLHFHBkOKSgOAwrIAl5cUCctcOVOR+tFy
	 ZW8plCsKPOHAEs32CVbDbkv4UL2xoXUeUkK44BEzCJU05W02dC0iiQO+LUEh223SBhiB1
	 ePtfP/7Q19HtrESRD4h0FGWw5Y0d2tnAmtpk8T5VtC7zCniZrt6ZsOnzYgTWUur67XMRO
	 npPOUcQoC6Hzt4rMAP35DVSGt3Q1HF4TyN+KS/HJ28cUzrndg2b0c7fQhTsoOh1/1cejQ
	 dMLVxCC7dqAnzBTi7uzADNjkhDNSzXAAhmm8IT+wMzE6CM1rj9ZcFI5BUKlnTDYRHpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2eiSZGky8yhRlTVxJ+sZ2NJuUmxuGPSsT2u7wRD+46g=;
	b=3l/T7I9cnsxIktCYyjIgKQo05tyBgNJnMS63DcTRQz36iJtkQ8x/thp0aEehWM+fKq9r
	 zoO2pVhoRooUV+fUQzoHFQ/OzvbFWcWUpoluS0gQyBYkbGWlMMKpJZneAAdkXxisWuqJC
	 GPboAa4znKsrgk1mNyCPXf5pViRgYm9kiE0LwN1d6BFiPoxx9RZLk/eqsKctRyx83iRRt
	 BIEV8OitEjGCZ/waAQOufnw7WxS+TxZWiXSTExhVwolToIED9hPA3Y8jOqDtsLcHgJ22k
	 QCK8hLfebVERVxjcGHE5YWsZk3nmrfHYZy3cI3ZksfrDOGs4Ajtr8MYMnZ3+5gxwysQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh+rzEqF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF541606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 20:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF541606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qh+rzEqF
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so34125677b3.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 12:20:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796674854; cv=none;
        d=google.com; s=arc-20260327;
        b=o1Eny4BzPj/rWFAQfaLRz0eOAG+rnIN9XpKwfVOsu3n26eFZEgtXvOqwtjV9NjoZwE
         nP1pKbHOhq9TVDo2QTj5nRFUShTHCzL4PByIWSnw4ilk6H+mixkLXFo6wXjjTmNTkiTK
         tgq8ik+y+75rFZNDkRGlRDagcN/0hd11WUGMNaldDTv6Vc3pZLjWy+CVbuKJopXd1JfS
         unPOp5WC7J4Q1iVkQTZcokSeqTlk77CXJSkYL7aboT0xHNObF1WX4t21+iTGadoWc4ng
         PlJQa2xB9Dtlb3uUoe0au/BQo3Y4DeLxdDAuq4jFnHCVyc38iHSgbK3Iw1XM6nxOO+uU
         lLIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2eiSZGky8yhRlTVxJ+sZ2NJuUmxuGPSsT2u7wRD+46g=;
        fh=fJTvNhOwO3AM3tYUbNMUqA+BVc/up3gAa8zqoR5nDD4=;
        b=SxWwpjQ7ZMqF3SfGtqNUkGSH0IJUmoe1Z2mHQgYBLx7jNCmviH13vdYfk60D4u7qbq
         bRmifXTmYE4Oa3IEli3UdXOWzyoIoN/xhKhqCJLM8zm5IbOTa3ZYoDdPOX3OieoskRrd
         6ZK+tGbHMxT2E9+x7Sc5fdWlrb4vFn49arheAWbr8yZ3n+mo41En0TowKzfNFvMIz9e4
         +z6cmRwHrTReuNPlCtrywvZZmL+gIh6Rut+MOBzNG6DPINddT4TuQiPsrXJiVNM8vcvz
         WGEakdm4X5D7j3fKpiS7ycwhYMm7ULBoagIXBB5qqCY3azbVo2oG/FRlo79oH2uiNmwL
         iEHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796674854; x=1797279654; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2eiSZGky8yhRlTVxJ+sZ2NJuUmxuGPSsT2u7wRD+46g=;
        b=qh+rzEqF5ccUYoaqtc6it6WF0l4TRJv4z3UeppN1c0P0DweSCRBYjVUXW2gitIKj2C
         GPSNxlCOgQjCLWqXIiQccdioNIzLmUvWLxvx8FVPhVYOZ04Mt4MWiSqb4BGdPv26dDgX
         PTUuA8oPTz5b5u1Ky4gDwRUZAvQJq6LBGowndXlSwR12YX1V99NiCgColJmrky0EOuAZ
         Tb1Cqxq2CVaM4o41WaQe4e7Z39TAlOsU6AsGdVGbRqbGetdoURxStMKWJzqKvG5+kcLL
         zfedkHgRI9PRqOnjW1A0DY6dEzHqvdIeLXQioYiRCvN6sJBwbPGghXbqlYtPZqxycONU
         fNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796674854; x=1797279654;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eiSZGky8yhRlTVxJ+sZ2NJuUmxuGPSsT2u7wRD+46g=;
        b=ucvLobqRynvgaMAT9m3R8hZFrkceWRHGTyv3R8bapmVDs+j2VPH4+fDfZTHwGbB0nU
         4UMUzWQ/nPfUGyykvh5fv32Wkqu8HkJRs02dsunt77aFM7zCiHuiZdQqpF8wlTQj5OXS
         6FUavZ5SKfGkjy/Soa1SCQ4PQXJpE/HAG5nrsOIs+6CZRkvCGOC57xb5CSZNrPBrj36U
         G9Mz1QLi+N3eD0w/R8E4m8+8D5oa8Kt5eRc3Zo/ZqOkh5u5z/QgnE7m8V5tFUPAO0N/I
         dnwwLr3U6Y6J1M3oQGE8qY8RylR0xMY4jB4fAUE/vF8Cu6wzGBxCkkAEpanEqwmXq4wT
         WP7g==
X-Gm-Message-State: AB4q+uGW8d8/XWz/t8W7IDkj24O5S2pRj1Xv13cd4cixlX61HJqCUayA
	XOW+gJIZHRSWrCNtvz5jm0fQ72j0ZV9danxR3cuUDO+fhqFp8/jPc5kpvzdESTcpyReB7t+2sUo
	877qtwxL6ns2ZNnO37o/VcKG3EOQK44OJ1L69bR7diA==
X-Gm-Gg: AZFdTZcpMu3GaNDrJVo/3FmoRmR77+dS5mJA7v4PS+QqqrbJ4jtaWyTkUEi5jNLuqLD
	VoDhVTjSZMEIeVO2v/CbtUizbDZFmvYy/K8IprYNZqCZTWwzQtqKxyPCu+HK7XY74QnYINR5lqU
	4X/s1EmFQ/geLoskkE8tQDxA9WZ4+F+NZ1bwZTIyzVEmeLrwA/inJe+eIbOYHg5lC5yvxk+5KVa
	KBp6G482TghQi0a5e/UnCJkf5CeFUDzktleBTNwfGQIDnBdKPkvVEjk+I4Gpn/wjSgNupf61TzB
	UL06eq8jn+vfnbIJnKzA7wBnR7FOHLikal+m4tUX3gqB6x0g1miXPAiTradlv7sfvv93yE7w5MY
	y44lQkzQ0ttm1tb9+MXYmsjMrOZxVmy9U7CxZ7QcClFK+oinzSS3Z0hsj26we65X+kLjtHIEcAe
	Ipu1a86f2aNuOXKJcs+E4gpCsdmxpQGNUZ/O251JEevXthOyj4KmDc1u95
X-Received: by 2002:a05:690c:6104:b0:8b5:240a:1b12 with SMTP id
 00721157ae682-8b660651cf7mr39424887b3.22.1796674853559; Mon, 07 Dec 2026
 12:20:53 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207141011.388219-1-rolandschober1968@gmail.com>
In-Reply-To: <20261207141011.388219-1-rolandschober1968@gmail.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Mon, 7 Dec 2026 15:20:42 -0500
X-Gm-Features: Aa3M54oYlt29acXSACNbmMJ3STSHv4BkyVbCzUTqg_TvGX4QPmZm4oR4On3q7kQ
Message-ID: <CABBYNZJLW=T7v2ZD=9bGoLD0ip5GWTodW6czXcHzCjWGJ34T6Q@mail.gmail.com>
Subject: Re: [RFC PATCH v3 0/6] Bluetooth: Periodic advertising and PAwR over MGMT
To: Roland Schober <rolandschober1968@gmail.com>
Cc: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Roland,

On Mon, Dec 7, 2026 at 9:10=E2=80=AFAM Roland Schober
<rolandschober1968@gmail.com> wrote:
>
> Hi Luiz,
>
> v3 of the RFC for periodic advertising and the advertiser side of
> Periodic Advertising with Responses (PAwR) over MGMT. It follows your
> answers to v2 and the review of Sashiko, which had 23 findings on v2.
> The commands, the events and their parameters are those of v2. What
> they do, and in which state they are refused, has changed.
>
> What is different from v2:
>
>  - Periodic advertising is enabled by Add Extended Advertising Data,
>    after the advertising set, and no longer by Add Periodic
>    Advertising Parameters. A step which fails later can then not
>    leave a train behind in the controller.
>  - An instance with a timeout and a train is kept when the timeout
>    ends (question 6 of v2): no Advertising Removed, the train and its
>    data requests go on, Add Extended Advertising Data starts the
>    advertising again and Remove Advertising ends the train. Over MGMT
>    every periodic instance is created with Add Extended Advertising
>    Parameters first, so none is "created solely for periodic
>    advertising". The queued removal of v2 is gone, and with it the
>    races Sashiko found there.
>  - Set Periodic Advertising Subevent Data is queued with
>    hci_cmd_sync_queue() and has a pending command with a completion
>    callback (question 2, see below).
>  - The kernel checks before anything is sent (question 3): the PAwR
>    parameters against each other and the interval, and the entries of
>    the subevent data against the subevents and the response slots of
>    the instance.
>  - The handlers only check and queue. The queued function takes the
>    values from the command, checks the instance again under
>    hdev->lock, and puts the old values back if the controller refuses.
>  - Add Periodic Advertising Parameters is refused with Busy while the
>    instance advertises or its train runs, while global advertising
>    uses its advertising set, and for the instance of a BIG. Add
>    Advertising and Add Extended Advertising Parameters are refused
>    with Busy for a periodic instance: it has to be removed first.
>  - A periodic instance gets an advertising SID no other instance has.
>  - The two events stay as they are, to all MGMT sockets (question 5):
>    Advertising Added and Advertising Removed do the same.
>
> Question 2, the delay of a queued Set Periodic Advertising Subevent
> Data. You were right: it is not the scheduling, it is an entry of the
> queue which waits for an event. Measured from the btmon timestamps of
> the data request event and of the command which answers it, with
> btmgmt answering every request at once (min / median / max):
>
>   emulator, nothing else going on          1.2 / 1.9 / 2.4 ms  (19)
>   Nordic controller, nothing else going on 0.6 / 1.3 / 5.6 ms  (96)
>
> With one LE connection set up, updated and closed while the train
> runs (Nordic controller), 82 of 89 answers were as fast as above and
> 7 waited 43 to 298 ms. The queue was held by LE Extended Create
> Connection (46 ms), LE Read Remote Features (244 ms), LE Connection
> Update (347 ms) and Disconnect (51 ms), each until its event. The
> controller refused 4 of the 7 as late. On the emulator, a broadcast
> sink for a broadcaster which is not there held the queue for 35 s in
> hci_le_pa_create_sync(), until its timeout; no answer and no Remove
> Advertising went out in that time.
>
> hci_send_cmd() in v2 avoided the wait, but its Command Complete ends
> the wait of the entry which waits for an event, as Sashiko found. So
> v3 queues the command and takes the late answers: the application
> gets the error, and the controller asks again for the next periodic
> advertising event.
>
> Questions:
>
> 1. Is there a way to send a command while an entry of the queue waits
>    for an event? If not, are the late answers acceptable to start
>    with?
>
> 2. Add Advertising and Add Extended Advertising Parameters for a
>    periodic instance fail with Busy, and Remove Advertising is the one
>    way out. They would replace the instance while the controller
>    still has its train. Is Busy what you would expect here?
>
> 3. User space cannot see whether the controller supports periodic
>    advertising and the PAwR advertiser, other than by Not Supported
>    from the commands. Do you want a bit for it, and where: in the
>    settings, or in the flags of Read Advertising Features?
>
> 4. From v2, open: the controller's Too Late error (0x46) reaches user
>    space as Failed. It stays that way unless a status of its own is
>    wanted.
>
> The findings of Sashiko on v2, in the order of its review, and what v3
> does for each:
>
> Patch 2 (hci_sync: Disable PA before removing an advertising set)
>   1. Handle 0x00 is missed when the function is called with instance 0
>      on a controller with a single set: the periodic advertising of
>      the instance which uses handle 0x00 is disabled then.
>   2. An array of HCI_MAX_ADV_INSTANCES is too small for a controller
>      with more sets: the instances are listed with
>      adv_instance_list_copy().
>
> Patch 3 (hci_event: Stop PA when an advertising set times out)
>   3. (High) The queued removal also removes an instance a BIG runs on:
>      nothing is removed any more. The instance is kept and marked as
>      expired, that of a BIG as well.
>   4. The instance stays behind if the queued removal fails,
>   5. the queued removal races with a MGMT command for the instance,
>   6. and each further event queues a removal again: there is no
>      queued work any more.
>
> Patch 4 (MGMT: Add Add Periodic Advertising Parameters command)
>   7. (Low) The command cannot grow: it is registered with
>      HCI_MGMT_VAR_LEN and may be longer than its parameters, as Add
>      Extended Advertising Parameters may. It has no flags field; see
>      question 3.
>   8. A train which is enabled here goes on if Add Extended Advertising
>      Data fails later and the instance is dropped: the train is
>      enabled by Add Extended Advertising Data, after the set, and a
>      periodic instance is not dropped when a command for it is
>      refused.
>   9. As 2.
>  10. After a command which the controller refuses, host and controller
>      differ: the instance is left as it was, and the extended
>      advertising parameters of an instance which was not periodic are
>      set again.
>  11. The PAwR parameters are not checked: they are, against their
>      ranges, each other and the interval. The check is the one of the
>      BlueZ emulator. For a single subevent or a single response slot
>      it is wider than the ranges of the HCI command, where the
>      interval and the spacing have no meaning.
>  12. No adv_busy() check: added.
>  13. A scannable instance is not refused: it is, and so is scan
>      response data for a periodic instance in Add Extended Advertising
>      Data.
>  14. Race with Set Advertising on a controller with a single set: the
>      command is refused with Busy while global advertising uses the
>      set, in the handler and again in the queued function.
>  15. The instance is changed before the command is queued, also that
>      of a BIG: it is changed in the queued function, with the values
>      of the command, and the instance of a BIG is refused.
>  16. All trains have advertising SID 0: a periodic instance gets a SID
>      which no other instance has.
>
> Patch 5 (MGMT: Add Add Periodic Advertising Data command)
>  17. Success if the instance is gone when the command runs: it fails
>      with Invalid Parameters.
>  18. No mgmt_le_support() check: added.
>  19. No adv_busy() and global advertising checks: added.
>  20. The data is copied into the instance before the command is
>      queued: it is copied in the queued function, after the instance
>      was checked again, and the old data is put back if the controller
>      refuses it.
>
> Patch 6 (MGMT: Add PAwR subevent data and response reports)
>  21. The events of handle 0x00 are dropped while advertising is
>      paused: they are forwarded for the instance which has subevents
>      on that handle, whether it advertises or not.
>  22. The pending command stays if the controller does not answer, and
>  23. (High) hci_send_cmd() ends the wait of a queued command: the
>      command is queued and completed by its callback. This also
>      closes the "known gap" of v2.
>
> After that I had the series reviewed again here, and ran Sashiko on it
> locally (0.9.7, with another model than sashiko.dev uses, so its
> result there can differ). That changed a few more things:
>
>  - Patch 1: the two events are named HCI_EVT_LE_*, as the events
>    around them are.
>  - Patch 2: Set LE off forgets the instances without a command to the
>    controller. With a train running, the next power off then failed.
>    Periodic advertising is disabled before the instances are
>    forgotten. If disabling it fails, the removal goes on.
>  - Patch 3: a BIG which takes an expired instance clears the mark. An
>    expired instance is no longer the current instance, and Add
>    Extended Advertising Data clears the mark only when the data is
>    set.
>  - Patch 4: if the controller refuses the parameters of an instance
>    which was periodic already, the SID of its set is put back as
>    well.
>  - Patch 5: an AD structure which does not end within the data is
>    refused.
>  - Patches 5 and 6: Not Supported without the controller features.
>
> The interface (patches 4 to 6):
>
>   Add Periodic Advertising Parameters (0x005d)
>       Makes an instance created with Add Extended Advertising Parameters
>       periodic, before Add Extended Advertising Data enables it and
>       starts the train. With a number of subevents it is PAwR, without
>       it is plain periodic advertising.
>   Add Periodic Advertising Data (0x005e)
>       The data of a plain periodic advertising train.
>   Periodic Advertising Subevent Data Request event (0x0035)
>       The controller asks for the data of a range of subevents.
>   Set Periodic Advertising Subevent Data (0x005f)
>       The answer: the data of one or more subevents, in one HCI command.
>   Periodic Advertising Response Report event (0x0036)
>       The responses received in the response slots of a subevent.
>
> The parameters and the entries are those of the HCI commands and
> events, in their units; the advertising handle is replaced by the
> instance.
>
> Not in this series:
>
>  - a way for user space to see the support (question 3), a properties
>    field (TxPower in the train), a MGMT status for Too Late;
>  - splitting an answer over several HCI commands, and tracking which
>    subevents the controller asked for: the controller refuses data
>    for a subevent it has not requested;
>  - periodic advertising data of more than one HCI command (252 octets);
>  - Periodic Advertising Sync Transfer over MGMT (the tests send
>    LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
>  - connecting to a synchronised device through a subevent
>    (LE Extended Create Connection [v2]);
>  - the scanner side.
>
> Known limits, not solved here:
>
>  - Suspend pauses advertising but not a train: the data requests of a
>    PAwR train keep coming.
>  - On a controller with a single set, instance 1 and global
>    advertising share handle 0x00. Set Advertising on while instance 1
>    has a train is refused by the controller but answered with
>    success, and directed advertising removes the set with the train.
>  - MGMT and ISO broadcast share the instance numbers. A BIG can take
>    an instance over which MGMT made periodic (it becomes plain
>    periodic advertising), and Remove Advertising for the instance of
>    a BIG removes its set. With patch 3, an instance with a timeout
>    which MGMT added and a BIG took over stays when the timeout ends,
>    without Advertising Removed; before, it was freed under the BIG.
>  - Answers which wait behind a held queue are all sent when it is
>    free, and each one the controller refuses logs an error.
>  - The instances are not reset when the controller is closed without
>    being powered off, so an instance can be marked for a set the
>    controller no longer has. Old, but periodic_enabled is one more
>    mark of that kind; patch 2 does not let it stop the removal.
>  - Old gaps which Sashiko touched and which are not changed:
>    add_ext_adv_params_complete() sends no reply when the instance is
>    gone, and add_adv_complete() removes all pending instances when
>    one command fails. The second one also takes a periodic instance
>    which is still pending when the controller refuses Add Extended
>    Advertising Data; only the checks of the handler keep it.
>  - MGMT_REVISION is not changed.
>
> Patch 2 replaces the fix I sent on its own after v1 ("Bluetooth:
> hci_sync: Disable PA before removing an advertising set"): that one
> can be dropped. It stands on its own and has a Fixes tag; a backport
> needs adv_instance_list_copy() (d7e77168da34). Patch 3 changes nothing
> for an instance without periodic advertising.
>
> Tested in two ways.
>
> With the BlueZ emulator: the BlueZ series (v4) has 61 mgmt-tester
> cases for the three commands, 33 before. New are cases for each check
> and each Busy state, a second instance with its own SID, the timeout
> (the instance stays, the requests go on, the advertising is started
> again, Remove Advertising ends the train), Set Powered off and Set LE
> off with a train, and removal and power off after a refused command.
> mgmt-tester passes 591 of 591. The other testers pass: iso 213, l2cap
> 152, sco 30, ioctl 28, mesh 10, smp 8, userchan 4. No KASAN or
> lockdep reports.
>
> With a real controller, in QEMU: the Nordic SoftDevice Controller on a
> simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
> the responder. Plain periodic advertising: the train starts, its data
> is set and changed while it runs, the instance is removed. PAwR: the
> train starts, the responder is connected and synchronised by PAST,
> and the responses arrive; of 90 data requests in 8 s, 86 are answered
> in time and 4 are late while the connection is set up (see above). An
> instance with a timeout of 2 s and a PAwR train: the controller sends
> LE Advertising Set Terminated and goes on with the train, the
> instance stays, 61 requests are answered, Add Periodic Advertising
> Parameters and Add Extended Advertising Parameters fail with Busy,
> Add Extended Advertising Data starts the advertising for another 2 s,
> and Remove Advertising disables the train and removes the set. No
> request comes after that.
>
> The Bluetooth code builds with W=3D1 without warnings, every patch
> builds on its own. I could not run sparse, a 32-bit build or an LLVM
> build here.
>
> The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
> commands, emulator and tests) is posted as
> "[RFC PATCH BlueZ v4 00/12] Periodic advertising and PAwR over MGMT".
>
> v2: "[RFC PATCH v2 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - New patch 3 for an instance with a timeout and a train (replaced
>    in v3), patch 2 with the message of the fix sent on its own,
>    rebased.
>
> v1: "[RFC PATCH 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>
> Roland Schober (6):
>   Bluetooth: hci: Add Periodic Advertising with Responses definitions
>   Bluetooth: hci_sync: Disable PA before removing an advertising set
>   Bluetooth: hci_event: Keep a periodic instance after its timeout
>   Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
>   Bluetooth: MGMT: Add Add Periodic Advertising Data command
>   Bluetooth: MGMT: Add PAwR subevent data and response reports
>
>  include/net/bluetooth/hci.h      |  59 +++
>  include/net/bluetooth/hci_core.h |  27 ++
>  include/net/bluetooth/hci_sync.h |   7 +
>  include/net/bluetooth/mgmt.h     |  92 ++++
>  net/bluetooth/hci_core.c         |   1 +
>  net/bluetooth/hci_event.c        | 111 ++++-
>  net/bluetooth/hci_sync.c         | 200 ++++++++-
>  net/bluetooth/mgmt.c             | 730 ++++++++++++++++++++++++++++++-
>  8 files changed, 1195 insertions(+), 32 deletions(-)
>
>
> base-commit: 2892a50b803affec7150e401867f729e9ae17169
> --
> 2.47.3

Sashiko flagged more problems:

https://sashiko.dev/#/patchset/20261207141011.388219-1-rolandschober1968%40=
gmail.com

--=20
Luiz Augusto von Dentz
