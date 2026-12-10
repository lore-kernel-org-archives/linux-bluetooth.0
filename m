Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939590;
	b=4I9ElLqwMg4Murv5jgs1ci4VmuLnlo3xTpJPCFfOiVYTR904su0sn4skZ0muPawH5vQw
	 wj/k4LNWs7UYWHUR8xYaLrkMQLyR6KsFZ/cQJMDYRY6mnuvbMPvXEV8LM8ZRpzBkGzq2d
	 77EbypIq0H8P9AupmwRgXUC9/NaRpFHoEsiOykPAH+NlahEMh8u/O2wh+cjsppnN8WMW7
	 dq2+0XqkV8yHY39+EKbXWAYJYfePyQmtQjapoo3LIOXmOvJYWI7MQhTmtB1kal51Eirdt
	 QyXAWRjUrUFD3Jozrri+dNQ/AmP4wAhi2pD9vkWrkJszYA7JjNiASPbhfuwbMUE8pwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939590;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aNEGyt5ab1tYkTerMO4/IWCrN5s5GoB0i7/TDEJmOK0=;
	b=J+kC51og/Qg4/9fZY/3q3pgo3vA2ftbaPTbO2/f1cLtxNCQbtL3L6ppqOrFJjaJVIvIQ
	 S/25gEadpq2cQyQRv/sVdG3nqocWdpikORcP/yrI08XPj8tX5Xdo3aTzriuJNb5RuY6pZ
	 jaRUqGy20PYR3mOVjiG+ga12lsZtsb7hf+q3FLNsDctdRe7figueiKd1fKD1tBhBABHfT
	 Gay2VsWGBgrbAXSJo5S/YVkxzmNK9TjCMsGSef9+5uFS/byBDZz9HSy1IR85O1vMiJTjm
	 vGhOK0VeLZOVQs/atHZHHsAsI2RCWDueOAqOHwl2j2DR1YV2YkheTUVxU0seSxX/+OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7idajx2m3fhnxgi2uia6xb3q5y.protonmail2 header.b=AZ6WDbuZ;
	arc=none smtp.remote-ip=79.135.106.31
Received: from mail-10631.protonmail.ch (mail-10631.protonmail.ch [79.135.106.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA554606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA554606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7idajx2m3fhnxgi2uia6xb3q5y.protonmail2 header.b=AZ6WDbuZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=7idajx2m3fhnxgi2uia6xb3q5y.protonmail2; t=1796939586;
	x=1797198786; bh=aNEGyt5ab1tYkTerMO4/IWCrN5s5GoB0i7/TDEJmOK0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AZ6WDbuZ+CF46XVd50GiJkKNrKRySKEsHOIM3zkYptzeIGrj32skPhxsjb32haRmx
	 1+K7knKPhTbQ07Vl4mxcYKa7PVapbbS2iG9WTLXGxkpN2ug5dyhJi37T+taDRujPI2
	 o/o9zsJmszo9Bwuf4ZUKBEEgmNe3K6ShxeDPk6yh0fuQ1+HRcWJSQ54iG/8bhwUcVW
	 0cRmQB0HHQ4k44dqo2G9pTs2BlVh4yqPGHt1LpRewDtH4HKk8QmAH+WomIaL4kzZ8p
	 Kb5XxZbTQ43uLWJk1W1aZdUTCbpy+r6IxLQ1EEmgJR7bK6rcMTLwzxGze5H2u9KAOB
	 dal3xredsmQEw==
Date: Thu, 10 Dec 2026 21:52:58 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, linux-kernel@vger.kernel.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v6 0/2] Bluetooth: Load LE connection event length hints
Message-ID: <20261210215230.929887-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 34b581eb157c271a0c039d4e2247c60d1533ba9a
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

This RFC lets userspace load per-peer LE connection event length hints
before the first central connection or parameter update. Loading a hint
does not schedule an extra HCI update or report that the controller has
changed its schedule. Userspace can load or clear a hint while connected;
the next ordinary command that carries the hint will use the new value.

Andrea measured two Cochlear processors on an Intel AX210 at a 20 ms
interval. With zero hints, one link often delivered about 25 packets/s
instead of 50. A 3.75 ms hint on both links brought both to 50 packets/s
in that setup. Applying it only in a second update cost 10=E2=80=9330 packe=
ts at
stream start. When a processor rejoined a running stream, the joining
hint alone did not prevent overlap. Reapplying the existing link's
parameters from userspace restored its rate.

For ASHA, Andrea estimates that one encrypted audio exchange takes about
1.7=E2=80=932.0 ms at LE 1M or about 1 ms at LE 2M, given his packet size a=
nd
link conditions. That gives userspace a starting point when choosing a
hint from the interval, PHY, packet size, set size and expected retries.
Android's 7.5 ms hint for a 20 ms interval is another example. Neither
value is a kernel default or a guaranteed controller reservation.

To address Luiz's portability concern, the interface exposes the hint
without choosing it or retrying links in the kernel. Compare per-handle
Number Of Completed Packets over steady playback, then check startup and
rejoin separately. Completed packets can reveal a sustained throughput
drop; they do not directly show the controller's event placement or
when sound reaches the listener. Reapplying parameters to an existing
member remains a separate userspace policy decision.

Changes since the sent v5:
- Make Load a store operation, and use it in existing HCI commands.
- Keep peer parameter replies on the ordinary HCI command queue and
  leave existing asynchronous HCI request matching unchanged.
- Match stored hints by identity, echo the MGMT address, and keep the
  hint separate from ordinary timing and auto-connect configuration.
- Handle opcode-zero credit-only events independently of completion.
  This correction is also applicable without the MGMT change.

Bluetooth W=3D1 subsystem builds pass with LE enabled and disabled.
Source-based GCC and Clang ASan/UBSan fixtures pass 24 checks each, with
five expected failures among 20 checks for the base credit handlers. This R=
FC
has not been run on vhci or hearing hardware. The earlier BlueZ CE
RFC is separate; it does not validate the revised Load semantics.

Previous v5 cover (Message-ID from the sender; archive not found at
preparation time):
https://lore.kernel.org/linux-bluetooth/20261210190849.254178-1-cochcoder@p=
roton.me/

Codex prepared the revised implementation, review text and tests from
the v6 re-review and the supplied maintainer discussion. The earlier
CE source design also received assistance from gpt-6.1-sol.

AI assistance: gpt-6.2-sol

base-commit: 683a8aa7362c3f582dae07ffc7ffe2cfe8c6c845

