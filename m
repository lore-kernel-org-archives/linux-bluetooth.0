Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594875;
	b=qhsV76PD1oKwHOF48CxCeBk3gMu/S7IsY/b76txoN9Xyxsy3kfSb119zhHhltHA/uqA6
	 7ZcEaTxBOxuUKZfXgxhmbM1ul5Ace2vLWW/FfX/phJBKwTSruveCPchKs5pE0yATGE4Er
	 rp7xP9AbMwXCWilWsPEDpah6A/e8GjEOAHFuJUjETwCydh7Y3tKL5Tq62hluSAwoeu/Nj
	 MVAbgkq+DMf84XsY4YPchm3mcVt2yfEfh1OZ1o0SR8fhlg7mx41OM4RMhODLk03x3RLXY
	 X4D0y/7ptc8wWktEaMnZDX9QVZeU+SRmhouu5x05KpybwKmWyVKdLeVWnt1aOhWEzgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594875;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=RHd8mgYm0c9fVQgdRvx/pfqZDa9YAZFOcnqz6cHLNos=;
	b=vQxizKd9PQDit0sGg92fW1RgDh3UszMCK87umGGTkXKm3a5KoupCe1U7aUSbSERnyzDF
	 UBWHh50h2MKha/7vUgKxERiIpa2nzMY3gWuxrJ1SJF6ifsSS/STcnX32g6u1mEUQt0D4Z
	 5UKTMjbLuB9jpfLy/QNDfwTW6XuKqKfd53PEkB3VgeL+ewJT9rPE/hfm1GkN+PwBBjR1c
	 YYH9BN1MEbqFcEwaofX4W6FGlzMCsSnj2DJoeEUPxnVLUJRk/CYVBc2OyXRT81SfqKPpN
	 aPw8Q2SpoZzTrbMzzrbF9GK2buP+64svOlPfL0y6Ni+IGPbzt8p7YJAYx51qXecvGYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVD8Y2+C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F13606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVD8Y2+C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797594875;
	b=wIRJKT5JKLTNXm9rhm818c5SDS/jkh813d8HcIO4OjywCkEeNV/tvgWchrQGx+fiF75e
	 HaEH/lnoNym5TNVH+x/tOXmeMvTawlTbir4CZga0ajAeOX48Sbw6eEBYWNcO56KObUuhL
	 iSXCXUeHHQnp1Kxte8I5AsbtEowoOjkMAgL0BoFNC9jdOkgHYn6Gm+Cd/O1SDHzZpo1nT
	 JQEs1KbmwZwWso5TYCk9lTrump1fROSzj2a627WTyO3HxpD3OyzIu0SD9Zm8EErDSnLi3
	 GUeAaSJ1yFtSGswYX3TN773/DjQY15UyiVssyDIb86PB5Tvjy0epGwPCWyh1ScyysHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594875;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=RHd8mgYm0c9fVQgdRvx/pfqZDa9YAZFOcnqz6cHLNos=;
	b=WsLIibG5DgIsuGqlX8WU9g5jrrTPpU5lVjQwaUC6fcQmg8rC4raAN+se+qg0xJUD5x5w
	 tbEOyYvfbHLGaWdq9bVmY0lmsd255vc692MfQUoGKNJ8uuK1x+/utjJ3d3+PtxpHyT1+6
	 sa/uixJZNqhIn01w2fyJ9A5QqmJU/8Uk4zxXpgRvXi9XMWS3xu7ItDXfbkV+QVVyh0RWT
	 GcfU4vHmv3Z3m+O1gqyMVYepShbjfLz22eegil7ZH/YRnhdXYakkIZCNXR7ASo5Q2pbUt
	 rnTnZDMWXGrdqjd8/89VY0yZ3BREhFUSuDaqB5ytMkf9c27pOUnXY8szs7GTRWaCcVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30F2C1F000D9
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594875;
	bh=RHd8mgYm0c9fVQgdRvx/pfqZDa9YAZFOcnqz6cHLNos=;
	h=From:Subject:Date:To:Reply-To;
	b=oVD8Y2+C8lpY2ODM3tR/GRqdp0WRhDi6LeteBhn4Xf8Z7RZAYPQO4Y6RSs3y4lPL5
	 hfpZ7NGIrlTJSbE5/ckOKzVJMpBDRleUplf3MHmmlN2t01t1hXI1X4HR0uQsrqYCEf
	 Z4c6YLeHTI9mye9ubgzSABXOGUJ0b+arEt0XSxgX+PIZtSvlYHQNr00eJLSh3zIhcM
	 /tcAmoUkf3Z7d9xxHL5mjjnigNgnVYlROuf3X5+59pAMH2f/wcXYhjlbJ45+0IeVGX
	 HUCxcqtrglqBZWGalwohpg7u7fhhVUcwThK+WhsTmA7neSETF9yHXWQd0mkFXeIdcv
	 AmDlMxa+q4Npw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 843D85529E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:34 +0000 (UTC)
From: Samuel Herdman via B4 Relay <devnull+lk.gzpc0.passmail.com@kernel.org>
Subject: [PATCH BlueZ 0/3] Skip client features on broken devices
Date: Fri, 18 Dec 2026 22:54:13 +1100
Message-Id: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOUeJWsC/yWMwQrCMBAFf6Xs2YUmSpEe/QzFQxNf7EqJkk1Ko
 fTfG/U4AzMrKZJAqW9WSphF5R0rmENDfhziEyyPymRb2xlrzuwnQcwcMOSSoDwbhu1wcnDH0Aa
 q4SchyPKb3ugyFVzp/tda3As+f4e0bTtsogZTfQAAAA==
X-Change-ID: 20261218-client-features-v1-e26e4beb3f0f
To: linux-bluetooth@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594873; l=1572;
 i=lk.gzpc0@passmail.com; s=linux-kernel-email; h=from:subject:message-id;
 bh=R2Tx1OkpB4y4mymCRNKGJS6Mkpidej/Qo3D0dwU2rYg=;
 b=cDo05n4NpW1DKyG062OsJ+25AueW40tPx3zk4KriTFKOrAaNjvks1zXiVZovZFLBtll7mtiGj
 YKG9DiRXNq6C/9/ZsLT6iAIYqtgZoz0eNnu+VVWQVzrh/7URNMtTZCu
X-Developer-Key: i=lk.gzpc0@passmail.com; a=ed25519;
 pk=tqivbAq+N5SMZTlmU8VfcD5yzezM4r5J8zXeFSl+KIE=
X-Endpoint-Received: by B4 Relay for
 lk.gzpc0@passmail.com/linux-kernel-email with auth_id=1519
X-Original-From: Samuel Herdman <lk.gzpc0@passmail.com>
Reply-To: lk.gzpc0@passmail.com

The Sony ULT FIELD 1 stops responding when Client Supported Features is
written over BR/EDR, so it has no audio when it reconnects. The same was
reported for the Marshall Motif II A.N.C. in issue #2800.

This skips the write for these two devices only.

Tested with a Sony ULT FIELD 1, firmware 3400:

- Unmodified 5.86: the write was sent on 3 of 4 connections. Nothing was
  received from the speaker more than 25 ms after it, and the link was
  lost to the supervision timeout 20 s later. The connection without
  the write streamed audio normally.
- With these changes: 4 of 4 reconnections on master and 6 of 6 on 5.86
  streamed audio. The speaker opened an ATT channel each time and there
  was no write.

The Marshall entry is based on the report and has not been tested.

Link: https://github.com/bluez/bluez/issues/2800
Link: https://github.com/bluez/bluez/issues/1092
Assisted-by: Claude:claude-opus-5-5
---
Samuel Herdman (3):
      shared/gatt-client: Add skip features function
      unit/test-gatt: Add test for skipping features
      device: Skip client features on broken devices

 src/device.c             | 45 ++++++++++++++++++++++++++++++++++++++
 src/shared/gatt-client.c | 16 ++++++++++++++
 src/shared/gatt-client.h |  1 +
 unit/test-gatt.c         | 56 ++++++++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 118 insertions(+)
---
base-commit: ed0f6f1b91746de0755123c7906073b9b8a0761f
change-id: 20261218-client-features-v1-e26e4beb3f0f

Best regards,
--  
Samuel Herdman <lk.gzpc0@passmail.com>


