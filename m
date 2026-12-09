Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818357;
	b=Cn5EFobxYc9iCG3uDo/Y0lZnVXRdD+DjXDeZImL2FEj7hutaaDzccieMJ+umZ9EWql7f
	 u7Nc9gQ6MeHQfpgAHnevvwEvGrH7A+OffrYp6Do2Vp6/ayB8Ej0h5vjKOZ0UHHMDl7GYM
	 qApZB8st8cICoXD57xgpa90FFg4S1+l+t7epWIuHxJ7i9ulmyg/LhCaRYdd5bof7EJWd7
	 f48YL3Z86JwdJlx1sXIwpjdU3FqGQgYQ9lCWjxFb007ofrEgq/2SpXIZedI1klGae/wNU
	 E6XpdXJjz+EXAUD3juK6JDLCdOcBW3U9qs5KZ3nQnYjNOPq56F5dSSvHijx5UjvvQMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818357;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MJg8xRAJB+BPQHL+9XakjEP1ipsgUF2QrJEUIZGNzVM=;
	b=JKq7rBxmeDZoHlqbtQKhz6lyg8fxxMaloUkD06+4Xrqfft5jWfsOvTzUmT8Cv3nXLwjU
	 zwDr1mlhvoLmQwCW8N+QUtglWNVUlZ/Qs5iyx3+NVJtjNSMz34JgOweayZzkwU676cfS3
	 JBVw2OdoorfpU3Ppd10c7Z4KKQVkj0H+wUiKy465bKv5rmMW8q3MBMyFOSyClgwRbwOM1
	 R2qoZICRb6b5vxBFAH+1AeWMODx4KMxnUIRKTWP3P3qcUgbJYbdS1McYyuIDIR1iaMFIQ
	 0RL7XqL6qddlI5VMRS+QJJ1QsiLn75G9ZbA3FYwdZFGUEzYv9Nwpq6OnhdeH7GyiV2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9SsMkBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C41606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9SsMkBY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796818357;
	b=GnfSXaCxg2K7nucNhi2qh086cRyGVLCuH/DaR5Toq3PJMXHW0NxxNyDygrXJlmJw3NUm
	 7PcpCTgDWS8owrAUgzpWIfoYRns6dDFPbISvrqG7zTAi7tnjYsmMQXrv/yi9KV35ie8Wm
	 AAjsb7ZXHr0Lpg9E6mioAJwzxTdEkVF05vb28eWD8jJgLAvqA/U+M1zHQqpiGOaS894sQ
	 p0o133IK+EnjAjzKW7YhJa7qvRHhbyun5UMLnqnMS2L6nircyhDU9aGCF8UH9wltLgyOy
	 VWFSXrD7P+mh+OYvxoU4O9If1ji16BimwcwOX9kzqFdgLXuQYvO0bJmINbOTtEnXyEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796818357;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MJg8xRAJB+BPQHL+9XakjEP1ipsgUF2QrJEUIZGNzVM=;
	b=UVlo197+XD1N3vxEQyce8tzegKJo0BleHnTE6elexwbgfq60DIWFYLTBV/H6E/uxMwIP
	 qV4vfmAin5EzN7PuoJuFPQhBB+KpEor4zE5TXgrG/l2K+SqB71u+mF15OTU5UYm+o64Kd
	 CKzN/tLyD23e8+d/uJc1WDMb+e6ir7EFwPp7cWt/LyEmt7TQOaFHjiDt3ntQGrxIQRCaH
	 OsmV+kB+d+YkXzlsOPdh2y/wVtiaCv6Rg1YyFOzjTkPUMXiT1+R0ssCPSpSc5zkft1jIN
	 jhLYwfoZEo9yOGNNS7rfwp1e2Wo8+RVBtqKsVQhF3cFVhKZ2NumY/UVxN4ANWj3yWuw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4FC21F00936
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818357;
	bh=MJg8xRAJB+BPQHL+9XakjEP1ipsgUF2QrJEUIZGNzVM=;
	h=From:Subject:Date:To:Reply-To;
	b=B9SsMkBY1DY5jUvyx54pkfPRM+t/SZ9SBVFnGun401eulhh98u6qEQrQdZpoka8bt
	 xrnEgSlcmErO7fOBpmafyR5udQf/JmXg5Mkzuu2q8xpHDGnzaoM2ShLAiyZ5o5RCQ0
	 jBvPFrEZRJmfUOYv3+NZy2W9j2a02Wd24eUT9esTmIUp2j2Cqb+U+Tgv5Q4Rernn+/
	 uoTL5u46cgS7umRIU3TVN9urvYPZsoa3/sTbxSK/oW9K5UPloftUbgcwFmy3niUbSJ
	 8cfAayne/7M6UeqmCHxH6IY8+xeU5Ttn5lYt/WOv1tPvwSFnSQ4P5UAEZ1QKnVEicW
	 +14ESAbpYuD2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 18A18518E8
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:12:36 +0000 (UTC)
From: =?utf-8?q?Beno=C3=AEt_Perrin_via_B4_Relay?= <devnull+benoit.perrin.m4x.org@kernel.org>
Subject: [PATCH BlueZ 0/2] audio: Fix A2DP service stuck connecting after
 Open collision
Date: Wed, 09 Dec 2026 13:09:23 +0100
Message-Id: <20261209-a2dp-open-collision-v1-0-20d53f68519e@m4x.org>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3USjlALd/ILUPN3k/JwcsHpdE3Mjc/M0Y6OUZNM0JaDOgqLUtMw
 KsKnRSk45palRSrG1tQC+9/B8bAAAAA==
X-Change-ID: 20261209-a2dp-open-collision-47277f32dc5f
To: Linux Bluetooth <linux-bluetooth@vger.kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796818355; l=1441;
 i=benoit.perrin@m4x.org; s=20261209; h=from:subject:message-id;
 bh=XsCcf1enLpNevVC4ExZ6wFnZP4a0fK4LelQ9d5tkKFk=;
 b=Ma8Aa6m/JE5zAinutSUaG2dnNPFCjELwuCCR25uAMNTeXE9TsUMozSJKGiVxbVmH77ZWwhwvw
 xJVedExRtbBCotanEP8cIZozf97NRX6wVLZbZF9qrmdTCjfBGmurOb7
X-Developer-Key: i=benoit.perrin@m4x.org; a=ed25519;
 pk=HULaTzCz1QTCbYwWJQ2w9pdGDSb2y5p16zHkLPREngU=
X-Endpoint-Received: by B4 Relay for benoit.perrin@m4x.org/20261209 with
 auth_id=1811
X-Original-From: =?utf-8?q?Beno=C3=AEt_Perrin?= <benoit.perrin@m4x.org>
Reply-To: benoit.perrin@m4x.org

Hi,

On BlueZ 5.85, bluetoothd ended up rejecting every Device1.Connect() to
a headset with br-connection-busy, until Device1.Disconnect() was
called. Its log points to an AVDTP Open collision, both sides sending an
Open for the same stream: the analysis is in
https://github.com/bluez/bluez/issues/2989.

Patch 1 completes the a2dp-sink or a2dp-source service when its stream
goes back to idle while it is still connecting. Patch 2 adds a
functional test, with a scripted sink sending the colliding Open: it
fails without patch 1.

Tested with the A2DP and AVRCP tests of test/functional, on x86_64 with
KVM.

I also ran patch 1 on top of 5.85 (Ubuntu 26.04) with the headset, a
Sony WF-1000XM6: 17 connections went fine, 11 of them with playback and
a switch to HFP and back, and one initiated by the headset. The
collision did not happen again, so only the test exercises the new
path.

Regards,
Benoît

---
Benoît Perrin (2):
      audio: Fix service stuck connecting when stream is released
      test: Cover A2DP Open collision

 doc/functional-a2dp.rst      |  36 ++++++++
 profiles/audio/sink.c        |   7 ++
 profiles/audio/source.c      |   7 ++
 test/functional/test_a2dp.py | 201 ++++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 249 insertions(+), 2 deletions(-)
---
base-commit: 8ac90df0cd920f04b80e8457715fad73e1d872e1
change-id: 20261209-a2dp-open-collision-47277f32dc5f


