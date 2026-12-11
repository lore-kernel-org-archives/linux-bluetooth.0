Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000940;
	b=ehq4OPC/EfW3PGv+TWUCADrchtEsvGZ5Sur4j/pJvy6I1QDeTcYMGomJO9G/TGEK+tWS
	 Fut2zt5vpHTjMKyfD/wYwlowq/HczTOuoaelqX8LcJSjLxBXM0KupzxqXKTN1N1GViSX7
	 mvAHugOe97EsRBnuC39mtBzT+T0ljOnzB0gMrHRk0Ik+mGvXtGDs49HW0COjrntL+VQGJ
	 uoWrTPEACSHTRh9zpskFtlDndCoa+/P4YhtcDVCS9t55DgTc70wJqyzKBjVlZscgQqFcm
	 uF2Oo0lgEk/n0jMlOcWkkZ5CFtImQhusqmz6KrKybxyx7rU1aLckmkq5Pjqkt9ooR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Mju/twzoYDPqfaR7/VV8YTsdTWzrv0m03f8LM9KJi/I=;
	b=tNLIepW0aTUnA4lgejb5n3h0rwfkKXfKRpT7aXnLx3rQOCsHj1sNcIANS7CdnqHLyhm4
	 jP3frEKaMM2Y2BzoTRwKCX5LZdKKlV5edX4299KGrkC6/2dFzvzpwJu9grsTRrbm93aAM
	 j66WLqxNvFnwMEm2Zecd/2HlIlBjPkUkR7He+m6gfnxU5AZ853L2bQbtaHjHuDfJsSWEg
	 dlb6GtYmxuahYswgKodC4QdXGrYllb03ZvwwziODbz6zr48Yt01rCC+PbCDAK8kHUEZ1E
	 MvXm4eyiIQ85vGV6qSgxl7oaFMly0R30ZInT+jJEBShNsQwIdcZlzzBphxa6eq/Os9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APtCWZLn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753B3606A31D;
	Fri, 11 Dec 2026 14:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=APtCWZLn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34DE91F01563;
	Fri, 11 Dec 2026 14:55:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000940;
	bh=Mju/twzoYDPqfaR7/VV8YTsdTWzrv0m03f8LM9KJi/I=;
	h=From:To:Cc:Subject:Date;
	b=APtCWZLnMCizrJ/d2LgLqsqFIZhJjwKMZcUAidh17ay88hsEOqEA/U8WA2eJ7ncRC
	 6ehoVZux6m2ohVeVhQKbnG3x6SX7aorhObW6WKagFnAuXAZY123MDnhFPh/r+GoMw4
	 latc4+YkIWDgZZ++TEPvqw2HModTepcAFUHpoUYS4Sa+WwtzojQnl1F+GA2ymQi/gC
	 2QIaIh42otmYVfh0KMql8JfSW4BGvTn+zajK1b9Lod+CfPTT0edBOdTHKjsAKvC1bi
	 tdrovMGjqQrxbuqumv/r0Zb10MdEsSbyanOJTjtuAyIlkyvtUgf+/5aWu6ryvQKjMr
	 jGyppQJO2j9GA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	"Gustavo F. Padovan" <gustavo@padovan.org>,
	Andrei Emeltchenko <andrei.emeltchenko@intel.com>,
	Gustavo Padovan <gustavo.padovan@collabora.co.uk>,
	Jakub Pawlowski <jpawlowski@google.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	linux-bluetooth@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Marcel Holtmann <marcel@holtmann.org>,
	Masatake YAMATO <yamato@redhat.com>,
	Maxim Krasnyansky <maxk@qualcomm.com>,
	Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>
Subject: [PATCH 0/9] Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
Date: Fri, 11 Dec 2026 14:54:00 +0000
Message-ID: <20261211145535.4008466-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This second Bluetooth batch fixes nine locking, connection-lifetime,
L2CAP flow-control, and SMP key-list serialisation bugs.

Cc: "Gustavo F. Padovan" <gustavo@padovan.org>
Cc: Andrei Emeltchenko <andrei.emeltchenko@intel.com>
Cc: Gustavo Padovan <gustavo.padovan@collabora.co.uk>
Cc: Jakub Pawlowski <jpawlowski@google.com>
Cc: Johan Hedberg <johan.hedberg@intel.com>
Cc: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>
Cc: Masatake YAMATO <yamato@redhat.com>
Cc: Maxim Krasnyansky <maxk@qualcomm.com>
Cc: Tetsuo Handa <penguin-kernel@i-love.sakura.ne.jp>

Lee Jones (9):
  Bluetooth: L2CAP: Set LE flow control mode for unbound LE CoC
    connect()
  Bluetooth: L2CAP: Unlink BT_OPEN child sockets during teardown
  Bluetooth: SMP: Protect conn->smp lookup in smp_conn_security()
  Bluetooth: hci_conn: Acquire connection reference when reusing
    scanning conn
  Bluetooth: hci_debugfs: Reject vendor_diag_write() on unregistering
    devices
  Bluetooth: Cache parent socket inode for bt_seq_show()
  Bluetooth: hci_sync: Validate conn by pointer in hci_abort_conn_sync()
  Bluetooth: SMP: Serialise identity_resolving_keys writers with
    irks_lock
  Bluetooth: SMP: Serialise long_term_keys writers with ltks_lock

 include/net/bluetooth/bluetooth.h |  1 +
 include/net/bluetooth/hci_core.h  |  7 +++
 include/net/bluetooth/l2cap.h     |  2 +
 net/bluetooth/af_bluetooth.c      |  4 +-
 net/bluetooth/hci_conn.c          |  3 +-
 net/bluetooth/hci_core.c          | 92 +++++++++++++++++++++++++++++--
 net/bluetooth/hci_debugfs.c       |  5 +-
 net/bluetooth/hci_event.c         | 18 ++++--
 net/bluetooth/hci_sync.c          | 21 +++++--
 net/bluetooth/l2cap_core.c        |  6 ++
 net/bluetooth/l2cap_sock.c        |  5 +-
 net/bluetooth/smp.c               | 52 +++++++++--------
 12 files changed, 174 insertions(+), 42 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

