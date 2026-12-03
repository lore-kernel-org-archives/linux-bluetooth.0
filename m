Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323284;
	b=u1bZXUlavLT3Zwo9Zumm3bzadaE28CKemOT5rdDrNSnIdXb1UJBUqLQS8dmx0M3dgWG9
	 vc1Q0HDJMtPrjk2LIDITD1kk/+2RWiEBIyI1Ar2foSs5fFJqj7ouApLr20aDj53SCzb2w
	 SISBEvI/wVB8iqQKh95R3ttcivBsJr7CU+P+EJWotlc3gkaiR4ZX4URGfyeTvqu1mpxTn
	 db4TXwbo5PcJ8Ivpi10mWplaVjlKvtc7fRVX/kPJT8JSNJ3Ui6OOkI2PVJ24Tx4PDAa1h
	 t9cIRKgRCJ/ADv6KiHdCNFKoBawAdbT3Rzri4RWvi4PpzSs8ZQmnMQnehSHsWfZ6ICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323284;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TE5k5WDOLrxBJmZQauiop165M5QpPttKnbwkjWvOquI=;
	b=gDnjuACFG/KKh62uc+34JKRvE4l1atH+tDn7nD6CVmKlGzptSX9WJclMcNhjHZhjl9zV
	 2qo1T2WXl5vpSfsS8Ldf1p2rwhuVMucJDbheDBzdCS4RKmN2oaELbuqeta+W9D0bh/Xf2
	 XgndS0zSxLQSO5zWJp60fFZ9XwRXxk+6pGGyXS+sva+ZSZSuhZTif5A/e5+sO5sGKuCkM
	 xT+qXfwntx5LPODIKnt/mF6ISea/QdtAv8+afC0yjbIkEO6DX9Jp6ZDOuW66mDAUdzm+K
	 BTPNGmKRntVwyAxFHMDBGtcfisytdV9VGyVf8aSVqJkRK3Ut5jOSgjrQqbiV+hC3eIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gt1QdIVl;
	arc=none smtp.remote-ip=79.135.106.121
Received: from mail-106121.protonmail.ch (mail-106121.protonmail.ch [79.135.106.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5789E606A336
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5789E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=gt1QdIVl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796323279; x=1796582479;
	bh=TE5k5WDOLrxBJmZQauiop165M5QpPttKnbwkjWvOquI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=gt1QdIVlDylGyZyTSufmp2bCTlcGP1AGwUsLaJiDGFaVuWXHLRQziNQMaiMlck4Ub
	 pw+w8NkxYJXWQVTzYnrQyZzERRIlo9R6XwC0SVv+ZdzSak4v2FsE/yHRZ28PBzqtUP
	 mj+BBm188e2JYG7eFAOujg11lSSl6tVLfdLRbTEROnKQwXVe2jYz9G0A9Cv/v5xdhm
	 oLV8CEeyJq1OYRJUlIG6NRVS0dqFVG3nu1QrP42zZfHTa1sWIN0qq+lGP74pJsB/ZN
	 zJ/VOZQOIY5L/iiHmH2rT4OnJleon+qDb3+4Bxyt4mtZRU3BynLN2X14lDCln6yImx
	 9i2e3gUmQUfWQ==
Date: Thu, 03 Dec 2026 18:41:14 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org
Subject: [RFC PATCH v3 0/2] Bluetooth: Load LE connection event length hints through MGMT
Message-ID: <20261203184044.134357-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: e827aa1899e41ac33ab363ac7afa6f94143ac440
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

This series adds a way to supply advisory LE connection event length
hints per peer. It also ensures that an LE connection update completes
the synchronous request for the correct connection.

Changes since v2, in response to Luiz's review:

- Add an optional per-request completion matcher to the synchronous
  HCI command path.
- Replace the L2CAP socket option with a privileged MGMT command.
  Keep the existing Load Connection Parameters wire format unchanged.

BlueZ needs to switch to the new MGMT command and wait for the reply
before issuing ASHA START.

Validation: both diffs passed strict CheckPatch and the Bluetooth
build passed with W=3D1. The matcher, event dispatch, and MGMT fixtures
passed under GCC and Clang with UBSan.

AI assistance: OpenAI GPT-6 (via Codex).

Previous revision:
https://lore.kernel.org/linux-bluetooth/20261203015422.3562545-1-cochcoder@=
proton.me/

base-commit: 7a1a7a5baa1e0f84d0568fc999421ee7dcbccaf5

