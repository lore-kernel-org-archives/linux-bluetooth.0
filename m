Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749164;
	b=xZX7CMSYzdpEq3bQ3dVrWmqrdGo8MI1kE2wLOqdaPwlU3y3s9JuhoLhgANQawFt40g7y
	 NBHleBRNxLa7jOAdavZsRQE0qRroqehJ2fKcV5mVFq3SUhs+fQU+KshEMFmzo1BxzTJjV
	 wEzbznR+ZsE7rZYPIc0lPLCGkbASD3SZt0iIvEFyblTTt0sxyzN9yjn24bLAfDN0fAfRO
	 NEd1+nAevS3SgP5+w4r9Is2JEpI9pyfE81SjUM4y9Xy3MdtaWzdJv+SmK9OnFipq0uxZ/
	 QSE9SjCbXipMZ2pOdeKekbOl08OZ3Rhs+5AgtZYKPSrXn4ZzYrldtFEJYcg2e0CG7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EcaT5HnUTSNRXbs6y1XRNheiMVeVX+WsqCGJdT+C1pM=;
	b=P1iVO+yCols32FPPgkrPatUHcnaV6x7Jw6Pw5huu9amxaGEEx5b0j7GKi6gGrU/iRa13
	 JMPCt97W4E2bEZ2rdZyEvaDla6kk62d4BIuVYvnGb/Zz3R0jLe/GQWbHfF3LP6wfMz7mM
	 havSaa/eQCM5UeVnSJ3Z9qgGk6lNTYZwoI4anlyYlfXxt1BtudIP22zp5NWQdGcZWaSlR
	 wJmocZb6+h1uA0cseyJQ/nYAEHN7pOiBpdX/aR8RC9QMUA/1v8K/t7zDf0fYPpLdJLo/o
	 fCXVYrRKDAH1mKcuBaTYPaDmdn/b+HGegmmFOMG2QGrdi9QIlXnTbF7dIpF4t+vo28g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1TRXQAt;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F78606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1TRXQAt
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f02c224215so22471e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749163; x=1797353963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EcaT5HnUTSNRXbs6y1XRNheiMVeVX+WsqCGJdT+C1pM=;
        b=f1TRXQAtLihoWCLZEeDKdt1AMiK4dt1FDNzp5NyBGbBUoXaLRYv9icIpDhVBO2tBDQ
         GMzT4IPae9f6883oMPq/EyZ9tkMXVcyCWqJO1xArV39VTsP8uMO/9AjIrxV/C6/VOgq+
         bMtyhyUmDfQ97pKX3nfMGU32457NHjYsKstKIUddMGKvEAtfSKPbc7rVUcETdp6kPjDk
         mve8Oj1PHebGiP9dNL24va79ItOXHXSxJpEKwExIvNmpD8Sokl+mvn+L7Bk2k6Z31P47
         +Gx9XGRTv/nN1FPhjCVEpLNZPIrpBL7CTm++qdPr68oS/uhHsm5vnNjNdBRGgsDnHUXW
         MnwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749163; x=1797353963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EcaT5HnUTSNRXbs6y1XRNheiMVeVX+WsqCGJdT+C1pM=;
        b=lF6rmrY+UoMvDtFZUex208QAoq/KKQ7jnGhdutlcQCjgZMdibx+Gh73HeLLzlm/ezG
         e2HsxJAL8vebuCUeRJbyG9L+TWLLqzqd6nkmV0GbxPtQc41+3KFLxjRFMkqbLnxQUOHT
         c3FG0dmUP6imhzEWp3s/y3uIYgXJ+Joks7nurx2YPcbCFi6P5v7BBJOA+4lupgSTXZjL
         rbQKwT5ddJ03Qew2IQqa2G3WQXj2t1+pP0IOc+PyfrXbFwiD1iMTnIy8F7od1qAV6YJS
         JT4ziXPu65FqoYjOc23pXh4S2Fr1jDHbpEPQ1c+XDm8GPIA07/Z+YtGejY+q6dQe8PnM
         o7Tg==
X-Gm-Message-State: AB4q+uHG6mwXmiT72fsuLUBFp9RX95NNeQrH2PZ29yXLLEnFx+eKUwlp
	qbepf/6FwBSITBhEGAx2lje3FI6+OvQJ2YWaNfxwcspmtgP8DFsrKi18HLBJbcV7
X-Gm-Gg: AZFdTZczzBjCvYl9KRdmuw+xVzsxMmYpIbuRKyBEOvb+CaxJdrbYwLCiF2Tc/ySAeJx
	D9+t046mcXIJ/RHFsbH7LggUsvUh+4xJlDSc0LS83tWnjd9cEPfsaF53iJkgqbsFjgviHmtmt5o
	lOoZUvJ0HN7e7Oncj8DdSJgf/CoDOiTTqIaaakN+etw8HTZDPfPkRgjDqL5KZ2xAZaVO2I5r4UX
	9542vviAnYVBngDRVks6sVWraU6mO3OQM2lntOr38TbC8kY0dqqTJfV0TfVbZQPM8wNX2J4+2qR
	mXZzEzv0Zzk/JBJBLju3/wCmDpj6xi7YiMKJHEIw6+OLJhe7UD06SvTC61MpoOqta/x9oIjmnpv
	4D6VqES2cicScuN09OENjK2pUaPsfI8kEZfob5hWUVc5ou68gHBZ5cl50gcQ0CkiV9ycr7ioPxy
	9TyjXZ7Oc4QxNSdvoLvo3d/uwhlhHHnMFozJ8+PjgEUd99RLEsivQ1JP56vb6gTOBb8pCAG2M7l
	TYn/3TpaAz4v6venGCM1iugNTz7bVVwdei09A2TuJryXLBFaPPRMZAND7NVFu7Q55d2+ONbIcnX
	8vb3PMVPhtSE82Foy++rDRONhWDpziqdd3Mu/NMTIx62/lDe4+bd0y5c5uumXBYTIr60bqnXvEf
	lpuqdjPqryqnMV0OMe5NAy5t59K4MiWaz9wfff4ud+/Kfm+dkPhwyOQ22A6bydcRAMidZz8IDnm
	KS
X-Received: by 2002:a05:6123:2e:b0:5f0:416c:5bf2 with SMTP id 71dfb90a1353d-5f047cfeb66mr1582741e0c.13.1796749162759;
        Tue, 08 Dec 2026 08:59:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22db0424sm6954009241.3.2026.12.08.08.59.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v22 0/2] Bluetooth: L2CAP: Fix LE credits resuming channels pending security
Date: Tue,  8 Dec 2026 11:59:11 -0500
Message-ID: <20261208165913.2736018-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

An LE Flow Control Credit packet resumes the channel, which on a CoC
waiting for a security upgrade requested with BT_SECURITY drains queued
data and clears the socket suspension before the upgrade completes.

While the upgrade is pending, an established CoC is now moved to
BT_CONFIG with FLAG_PENDING_SECURITY set, like ATT, so credits are only
accounted, not acted upon, and the existing l2cap_security_cfm() path
resumes or closes the channel once the upgrade completes.

This set has a companion userspace set for BlueZ adding l2cap-tester
cases covering it:

  [PATCH BlueZ v1 0/2] l2cap-tester: Add tests for changing LE security
  with SMP pending

Changes in v22:
- Only consider the deferred channels whose response has not been sent
  when checking the ident of an Enhanced Credit Based request, instead
  of checking the state of established ones which BT_SECURITY may be
  changing.
- Restore the channel state before clearing FLAG_PENDING_SECURITY when
  completing a pending upgrade.

Changes in v21:
- Only move connection oriented channels to BT_CONFIG, LE raw sockets
  have no credits to resume them once the upgrade completes.
- Don't treat an established channel waiting for a security upgrade as
  refused when checking the ident of an Enhanced Credit Based request.
- Rebase on bluetooth-next.

Changes in v20:
- Read the channel state under its lock in l2cap_chan_connect(), so
  connect() returning EISCONN doesn't race with BT_SECURITY.

Changes in v19:
- Ignore credits for an Enhanced Credit Based channel whose response
  has not been sent, the peer doesn't know its CID yet.
- Only clear FLAG_DEFER_SETUP of a sibling under its lock when sending
  the Enhanced Credit Based response, so BT_SECURITY can't move it to
  BT_CONFIG after seeing the response pending.
- Only complete a pending upgrade from BT_SECURITY if the link meets the
  security level of the channel.
- Return EISCONN from connect() while an upgrade is pending.
- Check for a NULL socket in l2cap_sock_suspend_cb().

Changes in v18:
- Ignore credits on non connection oriented channels.
- Don't move an Enhanced Credit Based channel whose response has not
  been sent to BT_CONFIG.
- Let senders racing with BT_SECURITY queue data while the upgrade is
  pending instead of failing with ENOTCONN.
- Return the RX credits not returned while the upgrade was pending, and
  only resume the socket once the held data is sent and credits remain.
- Complete a pending upgrade when BT_SECURITY sets a level the link
  already meets.
- Don't claim key size and MIC are enforced in the commit message.

v21: https://lore.kernel.org/linux-bluetooth/20261204202912.1336184-1-luiz.dentz@gmail.com/

Kyle Pepper (2):
  Bluetooth: L2CAP: Restrict LE credits to connected CoCs
  Bluetooth: L2CAP: Keep credits from completing security upgrades

 include/net/bluetooth/l2cap.h | 14 +++++
 net/bluetooth/l2cap_core.c    | 96 ++++++++++++++++++++++++++++++++---
 net/bluetooth/l2cap_sock.c    | 38 ++++++++++++--
 3 files changed, 137 insertions(+), 11 deletions(-)

-- 
2.56.1

