Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929802;
	b=VOsV02JVbOh3VGH66fJtC/39R44jb+p33Tvhu7ngo57gWVHBm1VD6rc9phzRRSts6uFu
	 WsF5GDMHeX3td0gTbW86x3txvJZkN7ZDfCSunXFHsV+p8cm3J7QJJuDfbGGPppWnykOoE
	 HVkSd24ZFsToggL3NhLFg9iqpcB2W5M1c4mhPcG5voE9kWPE1qgnIACXLoScG2ta01Vqx
	 KOXTbXfxq0dBFqoVZDneiDbIdyBGuPMU68Ge7ibxL7h4MUr8J4Eu2huhAnUx3EF3e33KX
	 QHgWcV2gy/J2Lqc0fpXSJrk//YHJEDwnWO+4AhNwhycX+fEVWfg89P0KHBXh4gRYtRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929802;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fv2mxJyQxB7os0zKE8euccdun8v/XeCVfom247sFep8=;
	b=EEDUPyYwuBsUh5OhU0coxN5t94/+GfF3yRFLU+pEnZ2Wj4deWJMa2kcrm0lE3GHfUeOu
	 UBVC6NRVUDnBPnIyKmgSVCwiQ0bJzTQaXvjfosg+MimVx3kVPKQwzWF4Y7Kjq8ZQoBc9n
	 VgElYAZoeBrIysLAcZR6461fLVatENyjhhWDy6skXElzHr90gHknrYAliYzlHMEOv3YtS
	 swDrUh+d75H7cKpkl+abyczbU56sGrJTMX6qkhyrQd7x+slN3bvqsHhSm27UVKbs83S22
	 B6nTH7TVmWep1huXGkVTVivt1Ly0Z1Jylual/S0gTwjwNAzXZQDyiCH5Yx2yGvz8c4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=e6wugn54gfgihj72m4bl4fulcm.protonmail2 header.b="mZ/FPdg9";
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D42606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94D42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=e6wugn54gfgihj72m4bl4fulcm.protonmail2 header.b=mZ/FPdg9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=e6wugn54gfgihj72m4bl4fulcm.protonmail2; t=1796929789;
	x=1797188989; bh=fv2mxJyQxB7os0zKE8euccdun8v/XeCVfom247sFep8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mZ/FPdg9f5dL/riPpOpzzDc7ZIPv7KygZT1pa5Byfl2u5WqJ2ogpBJD8/L/3BwbeS
	 quZ4bPI0eyMN7YUS9LNqRFBNvl9a0CYiRxveENNIliRhKJC0JTEvMvSAFzzrVm0RND
	 VPU4+NXdNP0q1wKiR549F4R96LGB5AJX2weGTUUucpYRl58PFKcrpeslYKmsWOefKZ
	 CosJ4yn95zXKKjgP5Rk9MHdmDf7fXz6yUDIsBOkUtoq1SjSonsfDaGjTqCxiq+hC+1
	 VgnbS87hdAckOIS5887+GTUTnQvEhBE76dxbIW+ad4R2qLFjdOAYhM2hfc1YpPL/nf
	 JGM0K3rXi3xrw==
Date: Thu, 10 Dec 2026 19:09:45 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, artu72@gmail.com
Subject: [RFC PATCH v5 0/2] Bluetooth: Load LE connection event length hints through MGMT
Message-ID: <20261210190935.259218-1-cochcoder@proton.me>
In-Reply-To: <20261204010225.3029996-1-cochcoder@proton.me>
References: <20261203184044.134357-1-cochcoder@proton.me> <20261204010225.3029996-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: f5f0c130f7f94ceb97d64d008948e6d14bcf7b24
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Expose advisory LE connection event length hints through a privileged
per-peer MGMT command. Match LE Connection Update Complete to the pending
command before reporting a live update result.

Changes since RFC v4:
- Preserve timeout and HCI error status, purge abandoned sync commands,
  and reset stale matcher state before arming a request.
- Ignore unrelated command completions and cancel on disconnect.
- Protect IRK access with RCU, find pending RPA links, and reject RPA
  addresses in the identity-keyed MGMT interface.
- Preserve hints through parameter cleanup and load them for central
  connections created from events.
- Allow configuring links, serialize updates through Update Complete,
  and use the LE connection timeout when none is set.
- Report failed or stale hint commits instead of overwriting newer hints.

Previous RFC v4 cover (archive verified):
https://lore.kernel.org/linux-bluetooth/20261204010225.3029996-1-cochcoder@=
proton.me/

Known limits:
- A peer-initiated update on the same handle can still satisfy the wait;
  HCI provides no correlation identifier.
- Remove Device while a link stays up can still be undone by an in-flight
  command.
- Waiting for Update Complete can hold the cmd_sync queue until timeout
  when a controller omits the event for an unchanged update. This needs
  hardware testing.
- No hardware, mgmt-tester, sparse or vhci runtime tests were run for v5.
  Earlier UML/KASAN/lockdep results are supplied reports, not v5 results.

Patch 1 alone and the full series each pass make W=3D1 net/bluetooth/
with BT_LE=3Dy and BT_LE=3Dn. Unsigned strict CheckPatch passes; full stric=
t
checking only lacks the human DCO sign-offs. Both exports replay exactly
to their commit trees. The rebase preserves both patch changes.

Sashiko findings and the supplied follow-up diff drove this revision.
Codex folded the diff into two patches and prepared offline validation
and this cover. The supplied prompt names Claude:claude-sonnet-5-5;
that earlier model identity was not independently verified.

AI assistance: gpt-6.1-sol

Kyle Pepper (2):
  Bluetooth: Allow custom matching of synchronous LE events
  Bluetooth: Load LE connection event length hints through MGMT

 include/net/bluetooth/bluetooth.h |  14 ++
 include/net/bluetooth/hci_core.h  |  11 ++
 include/net/bluetooth/hci_sync.h  |  10 ++
 include/net/bluetooth/mgmt.h      |   8 +
 net/bluetooth/hci_conn.c          |  15 +-
 net/bluetooth/hci_core.c          |  12 ++
 net/bluetooth/hci_event.c         |  59 +++++--
 net/bluetooth/hci_sync.c          | 281 ++++++++++++++++++++++++++----
 net/bluetooth/mgmt.c              | 195 +++++++++++++++++++++
 9 files changed, 551 insertions(+), 54 deletions(-)


base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845

