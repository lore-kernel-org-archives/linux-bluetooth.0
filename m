Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392942;
	b=vfc5Vh6ScVAQk90k9/D8jYaxjlTMzaEi47XIdnoVkgskj/HDMy6Wy++4WRP2vnglxQVz
	 g9lvxylBkhvYMza4Qjod074wccj8y9puks1UhBNRbMn1ubfBmeBWP7scdBEf5m5IjGLbB
	 Iao1/aIozSLa95l9lknC8UcxyjjzafeRRowPLN4lAdArfBb9QkUqkVXksqoIPni28mHsc
	 elPaZ0xxVJdnr4mKFnICqVIvZs1zc5DleJy8RgeRFIf+oC+khF4WOl6o9Sj7pS+PGJkpy
	 HmE+rLhBaphxWgrT8AnE3BFh7hmq7VpL0D8PZF/TupPLx5scxfkUnMSgLnbwX2JgjZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BCnpmNEDdVCH6K15x9/Rm9Duj/bVZEtNwPbXI4JawXs=;
	b=FVR/McYXyuNCdwlnmZK8NUp9C/9Cai1EWT0MNGoOt32zlNXEaQIl8aGQrCxWa7G2IEQR
	 4fJbqLnPn4ZSc0AAxb+8zpsto46fDc5BUcCN5NEefLEsBeo96mGmNrQ/NfQLlcqI7ALjw
	 Rol8E1Xsze2j7jdWSkb2/uWAl7EGED2duyrQcNWTxyRIaXlLbW+Ic39nTLY/3fVrs874G
	 FKoM2sP0uIKhGbtyVJhcLRDKzlZ4SAJzYsBqY+i/Ooqh20zfe2IjuY1hQCBUuBaWy6Iq+
	 PIwj4LtQMgjDe5UBnMyRs3TLnmcZkRjH9HBkWPNcAx1wKZpFeUeKaBmViv1YUYqCMoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgW+miw8;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B70D6606A330
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 14:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B70D6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgW+miw8
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f020b2ebffso279264e0c.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 06:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796392941; x=1796997741; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCnpmNEDdVCH6K15x9/Rm9Duj/bVZEtNwPbXI4JawXs=;
        b=dgW+miw8cEgWgO4pkUBu913ie+BkA+DD1q8ccF/+kbMYEhjUYXl/gUTm9VWifgJwHu
         Ijf94+b/f+QUx7eX0CbOBssKXi4b9XRALyeJpLtd8tox2RmVSu89ER4wogIH7VqNxgyN
         0fYiyG5VoncFpSx3lvi8n1OxfyOQn01fA6ww+zsi+qnKYJZ27C+u+iItcrQsBpDNH96J
         x5qQS9uDn0FohdarZfjPNJVvGpOCB5LgV8IKVgupQRAay+B3OWXllC16IYItntoaVR9p
         +VeX0p0B+uiDUa5k/US703TSRIdTWBgDzQhx2Vg/1InFINWtRtEoCzEWD4ZKrdBBAv+S
         4bDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392941; x=1796997741;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCnpmNEDdVCH6K15x9/Rm9Duj/bVZEtNwPbXI4JawXs=;
        b=KpBxoIkZZivQXg4bueCd20nD/0bOVBByef4X4Xq0jMZgobqSk1o39H+93llUoO8UEp
         yQTDl+N6lAxQBMf777zu+E6tn5Sh1EHTJyOfd+DBkIWe9SEN4hnLd//Iuljrso7YryJy
         NaZhTuw1h2eX9Png8J5fUd09yCZf9/Gh3/ZN0YDOmU4VkRVDaVWNRLMojD4GHw7gpZlO
         VGvfZYucnytDjw9P+TBeAR1LOsHfSdC6aKcS3GBc1d3pXBpi9ZprozD6JDReGsnCaYZY
         aQaR/BItN1fQCB9O6iIo5uYFhlV1Ax19ooDO830QWOhGnAy2/wexVoZQb0Tc+L5rGVCt
         mALg==
X-Gm-Message-State: APuU4Z9XLZg6RGsWMP2PYStBFU9spzY4UvM43cqesoc/SK+QMmsTMjC0
	qKIwdy1r9cwLv1JzE92qqdMMpA/ivj03sBRmQ+aqp8qRGGzEv9vRNvU6g5z1pi4D
X-Gm-Gg: AZFdTZcgIvWdbG72CAMQBsG20mvn3pobrGczbrDEUtUf4Qy5CC1hJDHtjIhvNezwuiL
	/OYVXWFiUxBbFUgeq1OJHELJw5LsoyW6ZeXZXLlMVgSaR6zF1PMcAfKSvItXi+8HG/wCBjUok3Q
	j0GauvmSz3v/ZtD+S1ps5xBYjp2/4xFc+DEjTiQO/i47S5+rkVjMfJwJmEK7vqnZhRJB5QvX8tw
	iI2LZcrqri5AI6I/kAzhi8NRICP2Dj6OgBUMHk9XdnH529D2JhDKbOAdevOBIwysbvxChVRplK2
	hEpDqsPJntr0gD142kR0ORgCVTY74izq/OVJXddGVQoSIPHfltxvv36Mwi9uxtVw2KTBtFjuQSf
	ZsfXmkrZubJgViOezAxXuf/CtLV94YSPOOSZj5JzfYisrHIF0TlGm+K74W2jAgeK7oXRQKUJeOD
	JqjOQsLuSUPJWACP6eypfeqfAM87MVT+r8ZWKliFh5viVRQuy3rph/lOz9IcE1GOoL2AIJokNQ/
	jkaSHlqYLUTkPEf9aN3cmQ0wQyIHQqr5U81MXlQkQyXsesKXC/RP4w5XhygYykOnVdGLOiJibHL
	jauPLUSks+R51gUz7+MTNFdLjVU/St3bOBPoTRl4wjidr/YsTtNYpU779DrX487G2tJMGwkUDdR
	VhGN2j19pKo+TiiOs4dB1EH46nljYziBxW8wi/k1RJBZWqDkWCHMh68w=
X-Received: by 2002:a05:6122:21aa:b0:5ea:d2fa:c2e6 with SMTP id 71dfb90a1353d-5f01cfbf5b7mr1777246e0c.14.1796392940174;
        Fri, 04 Dec 2026 06:02:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99f22dc37f7sm1160510241.9.2026.12.04.06.02.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:02:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH v19 0/2] Bluetooth: L2CAP: Fix LE credits resuming channels pending security
Date: Fri,  4 Dec 2026 09:02:08 -0500
Message-ID: <20261204140210.1149344-1-luiz.dentz@gmail.com>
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

v18: https://lore.kernel.org/linux-bluetooth/20261203204620.930964-1-luiz.dentz@gmail.com/

Kyle Pepper (2):
  Bluetooth: L2CAP: Restrict LE credits to connected CoCs
  Bluetooth: L2CAP: Keep credits from completing security upgrades

 include/net/bluetooth/l2cap.h | 13 ++++++
 net/bluetooth/l2cap_core.c    | 77 +++++++++++++++++++++++++++++++----
 net/bluetooth/l2cap_sock.c    | 37 +++++++++++++++--
 3 files changed, 117 insertions(+), 10 deletions(-)

-- 
2.56.1

