Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797024096;
	b=NFjUsfV3YXX4BqBo2oYeX7e6tVJgCZMLZlsGa+rzi84doBKnHHkEdBKdEPK9XHF/H6Nn
	 glWarSBF3trsGKGmOOyk/h9mO++Wn78uFTUawmms24P0D4HjrHR1MQBtjEIGH0LEr9ani
	 dvUrY0qrRpxlVUGWUVniyMroGV0DAwN3BIEP1imPMV+EUuN2Zt6/f0/8b9nEBxtqxtiEn
	 2BTSs+g5ddbThM4uIhets5Ul2Q5k3uFFeQJjXo0CP/f0HdXHMI4jStCxHmAslvoGVj5it
	 B7SGN0cQvBnIiqfUbl9Os+LZKESXzj4tsObmcB3+dTKfvpe8eEx0ZwnkP0R4+Ff6saw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=fzjHV78RH9pUgkbdTIKzQS88/g3BFALywDNySVV8BiY=;
	b=SLpQfDsUFAbco1nmepIHBhjLLIOZO8uOXCu1mRfcQYC+MRhTAmVkFG5atxCERikzO3Fl
	 76494wWolVqSDWsraoSsYtBGy2WoBa0AObs34WlkOB4bhOtxZKpgZc981uapUz6YMgwYS
	 /imj61fgdBUaE3FOJHi/45mRb0a0ohY6YN84khelJhaj6sa6oAnEezSTPKAGKlFgUKN1d
	 QqIcfm/ASrJBdRQYi/tjryoFkbS1+G8c5ouusACSiadZgYFWHRgL0cIzHjMpj35mLocqX
	 Qi6Xq4m0EU4IavF26orJ5TvmzH0p0X18KOEY9bq5zCHWuI9g+NCh5PlKARxLBcGQlLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgayLtos;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8CE606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 21:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OgayLtos
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52759d62feso27005866b.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 13:21:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024094; cv=none;
        d=google.com; s=arc-20260327;
        b=S9Nh51bmQ8hG+ZMcxGNLZkpSPo4y/UvXmwx3BPB0IxPaB9OLliYkaAOzM8JaTXI51J
         EuSHhN6RaehAFz+fIn7NlZihtvFa0IHlFezDpM1RWFFOLgxGJbAO5cRpTNvDIJtZV/05
         UkpVQIrJMIhLMBFJndYDiooufhpjeYOXho4WfYT2iDUdUwklQKRLijDmv2H76G9+RHeN
         iDzMbRTRxnfqRAoS8pU7QC3d83nvMpT1bN191oNbrx/fLljhHXE9jcJp2MWRyBOFK6FL
         TnzPG76a52HLxA5wXIeoDwtOyQY6G1fxc8kezkuNKAXRtoFQJQMPM1KxmAYlWg57GWgC
         B1AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :dkim-signature;
        bh=fzjHV78RH9pUgkbdTIKzQS88/g3BFALywDNySVV8BiY=;
        fh=4lGQI6056MBa4/oovMyIYaKLn+Wz/24RGvUivMmQP8E=;
        b=eUlIAkCZ+nA497quqqxqIdXqyQPwjSanCwDfpBofMfZvWk6gZqxvU9T5B0e5BWvrtw
         VTKpIVz0ARs+P3VsaTANHHyK30L3a23Gt9Yu3I8t2gYC6rd9b5OuWx5i3bwA+fOXlKq3
         zqdHDeuJkpwi+xQla0dVr7W85HWBz8QEkOYdhCnOGFKr+ApX9RrbuQaTpBuhQVtVDy8M
         JS2sGExg6fjFxyrfBjjCl7DJEI5EVh91xIYCT56N64bNlC3CoVvU/Dg6MO0drCK3kPB2
         7AebW+vz0MFRJloXlhRIk7NTBIRcLjko0NyUO/3ELI9X3OAXFNWLV6Sm1P0jTzZ4PSL0
         UxnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797024094; x=1797628894; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzjHV78RH9pUgkbdTIKzQS88/g3BFALywDNySVV8BiY=;
        b=OgayLtosBJ/2ZE74Kz/AdIfXynU5VtlZ6q/LzRDhKLup+vmncOgvbXHYGfkXmBoWl4
         UL4Fcolzo9rZ7/q6H/pB495R8sZhCOJMhCJrBkNvCtUOq9qohmclPcseP0Nt2O1GahrG
         17zho+SBldBrwMpMcxiJsmOR6W/Rmi2QRHJZLRgaAzOFvn6MIbVENBVryEUKauI0oQr2
         b1fFFpg9z97z9N4opYMXD1+Z/eq2/lU/Ym/PP0aPDl+gcyKfnmueFL+8s75jO3kChPiL
         xgBvFEKWqF+kYa1YyfPBTahJ4D3hcWr5It6fQA1f36rzdphOYAhi4Onr9YOggn/9NWcQ
         2TtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024094; x=1797628894;
        h=content-type:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzjHV78RH9pUgkbdTIKzQS88/g3BFALywDNySVV8BiY=;
        b=bnGSDPZrEBA0FVf8WoMvGPync4l6pd0U9Bw1+2d/vObfS6OzmaJ/IeE8WoS7kGG6Hv
         79CXfNedQXUm6TZ32OI1p09q3Xs9iYvNhwI2KfWJyQDYbIz0VMCUpF5nVWlCdrZ4vuFp
         PTsvnNcR3Nl7S7SDYuwKuk23opx0KX6nvN797RM+H/MpKB0XU6yx+e3HVW27ZZiICV4o
         Bs7e1W79nFGHnvlzE9shmh/7mXycmIDXbSxABPjD7tyYIPWHTDKpfsxQ7ZTf5uUfy4gB
         T9lgbGVTOD9S38fCNA5ZzSJWrURWCXD5fsRBCznA5DVdXqyxkSM92BeTxFXM+Okkt201
         YuQQ==
X-Gm-Message-State: APuU4Z9JmlHgxVd61t08bef2J4/ga8dKfFebwKVdsjJlZOsrXIvFe0lS
	Qq0N4pISXpMr7PwiT9WowEo7Xlms/EQyUZ+o/mBKHpAk6sQfmczQakJTFSD33eMqRTlR3oM4P2T
	2PzVBAkPEreD1JeHXAwGFaKMYRlJzRwOqVgIihnA=
X-Gm-Gg: AZFdTZfoJXtx7zUiDMrker7BRGn5soFkMSkkQg6+lyc49IFpRJ6JIionZnHYBg6pgBQ
	PQO4Sn0gMgGIfwzqqVlZJ2GUIE4BihLlL40WuoWNhKZlQzeeWkL+AAE0MscbtuxndtUookwBkSH
	GD5kB0+NRq1LswNbgpqcOEyPFuQDux6roHYMrP0t1z6HfX3ONMptpgP9yTQ3Wfmc/WcvpvLuq4y
	+LdSZAmpkUsu12vCZdIJW4q8tpcGTW2vWmr2S9eXXO5rfePLePvZFI2IREmGgE4I3eyROu3AvHE
	lAXGYot924Y/vltOYp6mZs2TuX3aWmjwQvStqQwY672MLDSqsoYMw64dHQUkd8N0nHSC7xOz6uz
	VFN6v99qbQNCPZXIPMcdLeqTzbnNiBKfWVhqXYbKXL+ifqMyfI1lxMWaMh2fW3W+hZ9tGub5qAz
	UxZB2zXJlkazWwsSE=
X-Received: by 2002:a05:6938:a08b:20b0:c55:8a64:d325 with SMTP id
 a640c23a62f3a-c55e928fda7mr48666866b.0.1797024094143; Fri, 11 Dec 2026
 13:21:34 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211092645.139008-1-rolandschober1968@gmail.com>
In-Reply-To: <20261211092645.139008-1-rolandschober1968@gmail.com>
From: Roland Schober <rolandschober1968@gmail.com>
Date: Fri, 11 Dec 2026 22:21:23 +0100
X-Gm-Features: Aa3M54o1vUAWCltLYTyf01AKaxBlnbKmZaqkn5pKwtOQvWO_3xl1YGZefG0phxs
Message-ID: <CAC3RtN_YC4Tz0iJ1QzJgkw=-rzzC6YUwjjH93XFbaR_3VBaqjg@mail.gmail.com>
Subject: Re: [RFC PATCH v20 0/5] Bluetooth: Periodic advertising and PAwR over MGMT
To: linux-bluetooth@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I withdraw this series; please ignore v20 and the earlier versions.
I would like to agree on the scope and on some restrictions how to
integrate PAWR.

Roland


Am Fr., 11. Dez. 2026 um 10:26 Uhr schrieb Roland Schober
<rolandschober1968@gmail.com>:
>
> Hi Luiz,
>
> v20 of the RFC for periodic advertising and the advertiser side of
> Periodic Advertising with Responses (PAwR) over MGMT.
>
> v20 answers the review of v19. Only patch 3 is changed; patches 1, 2, 4
> and 5 are those of v19. The proposal of v18 for the host suspend is
> unchanged, and I would still like your view on it:
>
>  - A suspend of the host stops every train set up over MGMT and
>    removes its instance, with Advertising Removed (patch 3). Nothing
>    sets it up again at resume; user space does, if it still wants the
>    train. This is what happens to a BIG on master: the suspend
>    disconnects it, and its periodic advertising ends with it.
>  - It is the simplest of the three ways the series has tried. v16
>    masked the PAwR events while suspended, which needed state kept
>    over close, open and resume, and that is where its findings were.
>    v17 let the train and its events go on, which Sashiko flagged
>    twice (power, and the PAwR events waking the host). Stopping the
>    train and keeping the instance would need a restart at resume, and
>    the devices synchronised to the train lose it either way, as a new
>    train has new timing. Removing the instance keeps no state over the
>    suspend and needs nothing at resume.
>  - The suspend uses the helper Set Low Energy off already uses
>    (hci_remove_per_adv_instances_sync()), right after advertising is
>    paused. If a command does not get through, the instance stays and
>    the suspend goes on, as it does when advertising cannot be paused.
>
> If this is acceptable to you, I would keep the interface and the rules
> of the series as they are now and only fix what review finds.
>
> What the reviews find now is in the error paths of patch 3: a command
> the controller does not answer, or a race of queued commands with a
> removal. Each round fixes those and finds the next ones a step deeper.
> I would rather stop here and ask you whether the known limits below
> are acceptable for the series, or which of them you want solved before
> it can go further.
>
> Sashiko on v19: patches 1, 2, 4 and 5 without findings.
>
>  - Patch 3, Medium, "a lost enable of the set leaves adv->enabled
>    false, and the removal is then refused": right, and it came with
>    the change of v19 which keeps the instance. The set is now counted
>    as enabled after a lost enable, so that the removal disables it
>    first.
>  - Patch 3, Medium, "an instance kept after a lost command is
>    advertised again without its train": right. A periodic instance
>    whose train does not run is now held back as one which waits for
>    its data; only Add Extended Advertising Data starts it again.
>  - Patch 3, Medium, "Add Extended Advertising Data queued for a
>    periodic instance which is removed and added again meanwhile sets
>    its data in the new one": right. The command now fails with Invalid
>    Parameters unless the instance is periodic at its turn. From
>    reading, not tested: the window is between two queued commands.
>  - Patch 3, Medium, "add_ext_adv_data_failed() ignores an error of the
>    removal of the set": the removal comes after a failed start, and
>    when it fails as well, the instance is dropped as on master for an
>    extended advertising instance whose start fails; the set stays on
>    the controller until power off or Set Low Energy off, which clear
>    all sets. Listed below as a limit.
>  - Patch 3, Medium, "a train set up while the host suspends": the
>    known limit below.
>  - Patch 3, Medium and Low, the read of advertising_paused and
>    HCI_LE_PER_ADV: as answered on v17 and v18.
>
> The two right findings which could be staged have a mgmt-tester case
> which failed before the change. The emulator refused to disable a set
> which is not enabled; Core Vol 4 Part E 7.8.56 says this has no
> effect, and the BlueZ series fixes that.
>
> Sashiko on v18: patches 1, 2 and 4 without findings.
>
>  - Patch 3, Medium, "the suspend returns early after a lost command
>    and leaves it half done": right. The suspend now goes on, as it
>    does for the other steps of hci_suspend_sync().
>  - Patch 3, Medium, "add_ext_adv_data_failed() drops the instance
>    after a lost command, and its set stays on the controller": right.
>    After a lost command the instance now stays, as it did after a
>    lost enable of the train, so that its removal, a suspend, power off
>    or Set Low Energy off remove the set.
>  - Patch 5, Low, "Set PA Subevent Data is not Not Supported on a
>    single advertising set": changed, as for the other two commands.
>  - Patch 3, Medium, "a second Add Periodic Advertising Parameters
>    fails and a queued Add Extended Advertising Data starts the train
>    with the earlier parameters": that is the intended result. A failed
>    command leaves the instance as it was, so the train starts with the
>    parameters the instance had. The commit message and the BlueZ
>    document now say so; Invalid Parameters is for an instance which is
>    not periodic after the failure.
>  - Patch 3, Medium, "a train set up while the host suspends": this is
>    the known limit below; a queued Add Periodic Advertising Parameters
>    is not seen by the removal either.
>  - Patch 3, Low, HCI_LE_PER_ADV and the read of advertising_paused:
>    as answered on v17. Nothing reads HCI_LE_PER_ADV, and the handlers
>    read advertising_paused as Set Advertising does on master.
>
> What a review may raise again, and why it is not changed:
>
>  - "A timeout in the cleanup after a refused enable is reported
>    instead of the reason of the controller, as Authentication Failed":
>    the command did fail with a timeout as well, and -ETIMEDOUT maps to
>    that status on master for every MGMT command.
>  - "per_adv_params_valid() refuses PAwR without response slots": in
>    Core 6.3 Vol 4 Part E 7.8.61, Num_Response_Slots,
>    Response_Slot_Delay and Response_Slot_Spacing have no value 0x00;
>    "Periodic Advertising without responses" for 0x00 is only in the LE
>    Periodic Advertising Sync Established event (7.7.65.14), on the side
>    of a scanner. A comment in the code says so.
>  - "per_adv_params_valid() should multiply by Num_Response_Slots -
>    1": Core 6.3 Vol 4 Part E 7.8.61: "The Response_Slot_Spacing shall
>    be less than or equal to 10 x (Subevent_Interval -
>    Response_Slot_Delay) / Num_Response_Slots." The check is that
>    sentence, and the controller applies the same; a comment in the
>    code quotes it.
>  - "The subevents should be checked against the maximum interval":
>    Core Vol 4 Part E 7.8.61 asks for the minimum: "Num_Subevents x
>    Subevent_Interval shall be less than or equal to
>    Periodic_Advertising_Interval_Min". The comment quotes it.
>  - "With one subevent, or one response slot, the range checks of the
>    subevent interval and the slot spacing refuse valid values": the
>    controller ignores those two values then (7.8.61), but the ranges
>    of the command still apply, see above.
>  - "A periodic instance is advertised without its train after power
>    off and on": with extended advertising, power off removes every
>    instance (LE Clear Advertising Sets) and sends Advertising
>    Removed. A case shows it.
>  - "A BIG whose last BIS is closed, with terminate_big_sync() still
>    queued, is not seen by the check of the command": right. The
>    command is then accepted, and the queued work ends the BIG and
>    removes the set of the BIG before the command has its turn, so
>    the two do not exist side by side. If both name the same instance
>    number, the command finds no instance at its turn and fails with
>    Invalid Parameters. From reading, not tested.
>  - pawr_scan_capable() in patch 1 has no user yet; it is for the
>    scanner side.
>  - "adv_cmd_pending() walks the private cmd_sync_work_list": it does,
>    under cmd_sync_work_lock and in the lock order of the queue
>    functions; hci_cmd_sync_lookup_entry() matches one data pointer, not
>    the instance in it. A lookup helper in hci_sync.c is easy to add if
>    you prefer it there.
>  - "Why a new command, and not optional fields of Add Extended
>    Advertising Parameters": that command creates the instance and is
>    answered at once in some states; the periodic parameters have
>    their own checks, Busy rules and controller command, and an
>    instance is made periodic only before its data enables it. A
>    separate command keeps Add Extended Advertising Parameters as it
>    is for its users. I can fold it into optional fields if you prefer.
>  - "hdev->adv_cmd_queued is a MGMT counter in struct hci_dev": it is
>    kept there because the instance can go away while the command runs.
>  - Patch 3 is large. I kept one patch so that every patch is complete
>    on its own; I can split it into the train helpers, the exclusions
>    and the command if you prefer.
>
> The interface (patches 3 to 5):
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
> instance. The layout is that of v8.
>
> Not in this series:
>
>  - a BIG next to a periodic instance of MGMT, see above;
>  - a controller with a single advertising set (since v17);
>  - setting a periodic instance up again after a suspend of the host:
>    it is removed, with Advertising Removed, see above;
>  - a bit which tells user space that the controller supports
>    periodic advertising and the PAwR advertiser, a properties field
>    (TxPower in the train), a MGMT status for Too Late;
>  - splitting an answer over several HCI commands, and tracking which
>    subevents the controller asked for: the controller refuses data
>    for a subevent it has not requested;
>  - periodic advertising data of more than one HCI command (252 octets);
>  - a timeout for a periodic instance;
>  - setting a periodic instance up again after a reset of the
>    controller: it is removed, with Advertising Removed;
>  - Periodic Advertising Sync Transfer over MGMT (the tests send
>    LE Periodic Advertising Set Info Transfer with HCI Cmd Sync);
>  - connecting to a synchronised device through a subevent
>    (LE Extended Create Connection [v2]);
>  - the scanner side.
>
> Known limits, not solved here:
>
>  - Set Connectable, and an expired resolvable private address, set up
>    the set of cur_adv_instance again (hci_start_ext_adv_sync()), which
>    can be a periodic instance whose train runs: the set is disabled
>    and set up again under the train. If the controller refuses a step,
>    the train runs without its set being advertised, and new devices
>    cannot find it. From reading, not tested.
>  - After a command of Add Extended Advertising Data which did not get
>    through, the instance stays, with its set counted as enabled if
>    that command was the enable of the set. It is not advertised again
>    without its train. If that was the enable of the train, the train
>    is counted as running, and Add Extended Advertising Data does not
>    enable it again. Remove Advertising and adding it again does.
>  - Add Extended Advertising Data for a periodic instance sets its data
>    when its turn comes. If the instance is removed and added again,
>    and made periodic again, before that turn, the data goes to the new
>    instance. From reading.
>  - When the start of a periodic instance fails and the removal of its
>    set fails as well, the instance is dropped and the set stays on the
>    controller until power off or Set Low Energy off.
>  - Add Advertising is answered before it is counted down, so an Add
>    Periodic Advertising Parameters sent right on that answer may get
>    Busy; the count is down once add_adv_complete() has left the
>    instance as it stays. Busy can be retried.
>  - A status of the controller which maps to -ETIMEDOUT cannot be told
>    from a command which timed out; disabling the trains at power off
>    and at removal stops at both. The command which follows decides.
>  - If LE Set Periodic Advertising Parameters times out after the set
>    was set up again for the command, the instance is restored in the
>    host only: the set keeps the new SID and the address of a periodic
>    instance until it is set up again. From reading, not tested.
>  - A periodic instance gets an advertising SID which no other
>    instance has when the command runs. An instance which is added
>    later has the SID 0, as every instance of MGMT on master; if the
>    periodic one kept 0, the two share it. A scanner still tells the
>    train by its SyncInfo.
>  - Set Periodic Advertising Subevent Data waits in the queue like any
>    command, also behind an entry which waits for an event (connection
>    setup). The answers are then all sent when the queue is free, too
>    late for their subevents, and each one the controller refuses logs
>    an error. I found no way to send a command past such an entry.
>  - Old gaps which Sashiko touched and which are not changed:
>    add_ext_adv_params_complete() sends no reply when the instance is
>    gone, and set_adv_sync() ignores the result of enabling global
>    advertising.
>  - A train is set up only while advertising is not paused. If nothing
>    is advertised, a suspend does not pause advertising, so a train set
>    up after the suspend has begun (by a process which is not frozen
>    yet) runs until the resume and is not removed; so does one whose
>    Add Periodic Advertising Parameters is still queued at the
>    suspend. hdev->suspended
>    cannot guard it: it stays set when the controller is powered off
>    while suspended and on after the resume, as hci_resume_dev() skips
>    a controller which is off. From reading; the case I tried for it
>    showed that flag instead.
>  - MGMT_REVISION is not changed.
>
> Patch 2 changes add_adv_complete() for every instance, not only for
> periodic ones; it has no Fixes tag and can be sent on its own if you
> prefer that. The fix I sent on its own after v1 ("Bluetooth:
> hci_sync: Disable PA before removing an advertising set") can still
> be dropped: patch 3 disables a train of MGMT before its set is
> removed, and the power off with a BIG is what the separate patch
> will be about.
>
> Tested in two ways.
>
> With the BlueZ emulator: the BlueZ series has 96 mgmt-tester and 2
> iso-tester cases for the series. mgmt-tester passes 626 of 626. The
> other testers pass: iso 215, l2cap 154, sco 30, ioctl 28, rfcomm 13,
> mesh 10, 6lowpan 9, smp 8, userchan 4, bnep 1. No KASAN or lockdep
> reports.
>
> With a real controller, in QEMU: the Nordic SoftDevice Controller on a
> simulated nRF52 (BabbleSim), with Zephyr's periodic_sync_rsp sample as
> the responder. The controller is built with two advertising sets, so
> the periodic instance has a set of its own. Plain periodic
> advertising: the train starts, its data is set and changed while it
> runs, the instance is removed. PAwR: the train starts, the responder
> is connected and synchronised by PAST, and the responses arrive; of 90
> data requests in 8 s, 85 are answered in time and 5 are late, behind
> the commands which set up and close the connection. Suspend and the
> reset are tested with the emulator only.
>
> The Bluetooth code builds with W=1 and with sparse without new
> warnings, every patch builds on its own. I could not run a 32-bit
> build or an LLVM build here.
>
> The BlueZ side (doc/mgmt-protocol.rst, btmon decoding, btmgmt
> commands, emulator and tests) is posted as
> "[RFC PATCH BlueZ v8 00/14] Periodic advertising and PAwR over MGMT".
> Its mgmt-tester cases are the ones run here, with the new cases of
> v14 to v20, which will be in its next version. Its document
> and its iso-tester cases still describe a BIG next to a periodic
> instance; v9 of it follows when the review of this version is in.
>
> v20:
>  - The findings of Sashiko on v19 (patch 3): the set is counted as
>    enabled after a lost enable; a periodic instance whose train does
>    not run is not advertised by itself; Add Extended Advertising Data
>    accepted for a periodic instance fails if the instance is not
>    periodic at its turn.
>
> v19: "[RFC PATCH v19 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The findings of Sashiko on v18: the suspend goes on after a lost
>    command, and an instance stays after a lost command of Add Extended
>    Advertising Data (patch 3); Set Periodic Advertising Subevent Data
>    is Not Supported on a single advertising set (patch 5); the commit
>    message of patch 3 says what a failed Add Periodic Advertising
>    Parameters leaves.
>
> v18: "[RFC PATCH v18 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - A suspend of the host removes the periodic instances and their
>    trains (patch 3); Set Low Energy off stops after a lost command
>    (patch 3); Add Periodic Advertising Data is Not Supported on a
>    single advertising set (patch 4); patch 5 says what the suspend
>    does. The findings of Sashiko on v17.
>
> v17: "[RFC PATCH v17 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - Smaller: no controller with a single advertising set; no masking of
>    the PAwR events while suspended (patch 5); Busy while advertising
>    is paused for a suspend (patch 3).
>  - The findings of Sashiko on v16 which hold: nothing more is sent
>    after a command which did not get through, and an instance whose
>    enable was lost stays; the data of a periodic instance is set when
>    its command has its turn; Add Periodic Advertising Parameters is
>    rejected on a controller powered off meanwhile (patch 3).
>
> v16: "[RFC PATCH v16 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The findings of Sashiko on v15: Set Advertising which has its turn
>    while advertising is paused sets what it asked for, also for the
>    resume (patch 3); the length check of the response report
>    (patch 5). Patches 1, 2 and 4 are those of v15.
>  - The findings of a local Sashiko run: nothing more is sent after a
>    timeout of the enable of a train (patch 3); the PAwR events stay
>    masked when the controller is closed and opened again while the
>    host is suspended (patch 5).
>
> v15: "[RFC PATCH v15 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The findings of Sashiko on v14: the check of Add Extended
>    Advertising Data behind a failed Add Periodic Advertising Parameters
>    looks at the parameters only, and a failed Add Extended Advertising
>    Data removes the set of a periodic instance (patch 3). Patches 1, 2,
>    4 and 5 are those of v14.
>
> v14: "[RFC PATCH v14 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The findings of Sashiko on v13: Set Low Energy off removes the sets
>    of periodic instances, Add Extended Advertising Data behind a failed
>    Add Periodic Advertising Parameters fails, WRITE_ONCE() for the
>    state of a connection as peripheral (patch 3). Patches 1, 2, 4 and
>    5 are those of v13.
>
> v13: "[RFC PATCH v13 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 3 findings of Sashiko on v12: Add Advertising is counted on the
>    controller, not on its instance; Busy also while a connection as
>    peripheral is queued (patch 3). Patches 1, 2, 4 and 5 are those of
>    v12.
>
> v12: "[RFC PATCH v12 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 3 findings of Sashiko on v11: Add Advertising is counted on
>    its instance until it is answered, no set disable after a lost PA
>    disable in the cleanup, a comment on the response slot values (patch
>    3). Patches 1, 2, 4 and 5 are those of v11. Rebased on
>    bluetooth-next 683a8aa7362c.
>
> v11: "[RFC PATCH v11 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 3 findings of Sashiko on v10: Busy while another command for
>    the instance is pending, no command after a lost one in the
>    rollback and at -ENODEV in the cleanup (patch 3).
>  - From a local Sashiko run: PAwR values in their ranges also where
>    the controller ignores them, at least one response slot (patch 3);
>    the data is kept after a lost command (patch 4). Patches 1, 2 and
>    5 are those of v10.
>
> v10: "[RFC PATCH v10 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 6 findings of Sashiko on v9: the mark of a queued command
>    holds back a resume, Set Advertising off leaves the set of a
>    periodic instance, Busy during a connection as peripheral on a
>    single set, -EHOSTDOWN stops the PA disable (patch 3);
>    hci_set_per_adv_data_sync() returns -EINVAL again (patch 4).
>    Patches 1, 2 and 5 are those of v9.
>
> v9: "[RFC PATCH v9 0/5] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - Smaller: "Bluetooth: hci_sync: Terminate BIGs before disabling
>    their PA" is not in the series; a BIG and a periodic instance of
>    MGMT exclude each other on a controller, and the code of the BIG
>    is not changed; on a single advertising set, Set Advertising and
>    the instance exclude each other (patch 3).
>
> v8: "[RFC PATCH v8 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 16 findings of Sashiko on v7. Power off deletes the BISes of
>    a terminated BIG (patch 2); a BIG removes only an advertising set
>    it made its own; instance 0x00 is never advertised on the set of
>    a periodic instance (patch 4).
>
> v7: "[RFC PATCH v7 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 8 findings of Sashiko on v6. Power off terminates the BIGs
>    before their periodic advertising (patch 2). A BIG is kept off a
>    periodic instance of MGMT also with another SID and on handle
>    0x00; the mark of a queued command is its pointer (patch 4).
>
> v6: "[RFC PATCH v6 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 10 findings of Sashiko on v5. Patch 2 only changes the power
>    off; the trains of MGMT and those of a BIG are kept apart (patch
>    4); the PAwR events are masked at every suspend (patch 6).
>
> v5: "[RFC PATCH v5 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 13 findings of Sashiko on v4. An instance with a timeout
>    cannot be made periodic; "Bluetooth: hci_event: Keep a periodic
>    instance after its timeout" is dropped.
>
> v4: "[RFC PATCH v4 0/7] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - The 14 findings of Sashiko on v3; Set Advertising is Busy on a
>    single set with a train; the PAwR events are masked while
>    suspended; new patch 4.
>
> v3: "[RFC PATCH v3 0/6] Bluetooth: Periodic advertising and PAwR over
> MGMT"
>  - Periodic advertising is enabled by Add Extended Advertising Data;
>    an instance with a train is kept when its timeout ends; Set
>    Periodic Advertising Subevent Data is queued; checks in the
>    kernel; the 23 findings of Sashiko on v2.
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
> Roland Schober (5):
>   Bluetooth: hci: Add Periodic Advertising with Responses definitions
>   Bluetooth: MGMT: End an advertising command for its instance only
>   Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
>   Bluetooth: MGMT: Add Add Periodic Advertising Data command
>   Bluetooth: MGMT: Add PAwR subevent data and response reports
>
>  include/net/bluetooth/hci.h      |   59 ++
>  include/net/bluetooth/hci_core.h |   36 +
>  include/net/bluetooth/hci_sync.h |   17 +
>  include/net/bluetooth/mgmt.h     |   92 +++
>  net/bluetooth/hci_conn.c         |   25 +
>  net/bluetooth/hci_event.c        |   98 +++
>  net/bluetooth/hci_sync.c         |  289 +++++++-
>  net/bluetooth/mgmt.c             | 1086 ++++++++++++++++++++++++++++--
>  8 files changed, 1629 insertions(+), 73 deletions(-)
>
> --
> 2.47.3
>
