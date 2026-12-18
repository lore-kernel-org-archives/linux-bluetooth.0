Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617272;
	b=wPsRf8hpAWIKBopKzKp7Ty83Zfn/5Uc+RRb2NbajWapEhOrrEgBFoM/mUzvpAv6w81U3
	 yqwOpZNuAcydzqPefGYASEXcIyENcXKeq9VV0vWQZZomez05TcGI24u5gijtp7kuBgTzj
	 YPfQJfy5aEVc/qvmb2BCk/TXY+IUwpSfL7LZQFXwvO6bPe7PZ2+q0kypuL20ZXo/YabpV
	 f/7y3T7+QM1bkkc6M2ggpQLlbROXyGgNHsbkXO3R6uEpO4nJ4p+CMh6O/hOL8wyKjpzeP
	 lj0v2h9u2euzwRyR6gaQziLreqKj0/Pg6hzNAO1B+y9h+iYICnwHYr7akUg8tls2a9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
	b=RM2/hp5x8KQ0BDBcEkr/P4Wu4Efz2mpV4qOlePoZTw5aCAG6bcFnNmIBtZ22ye3tPtT4
	 t8eqXDFmhyRUJkWdKXsK3RRhGmUOdPPRz7fgGPSAkA0Fck8DO3D95zXBiEnK1ezig6Aqc
	 kpKOhcF7S/VOXsVZSpfLwBDtViJSX2Uos2un8wyc9DGk8WovZpXEbEXVDz8F4/fDi0yQg
	 XUKlAEGxqkWLsmiM+TCfn2zbWVZZY5YJyfYxpnQKqug0NVx6rDNiIFzD/rP96HsYcd0dx
	 5scttNMgcu8GhI0dNpaD1Ny84wSkk3U/RlbjqSg/S0GEJ9hS/Ct5LmYVpXyiIgYcQYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr0Y4Zzm;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3490606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3490606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mr0Y4Zzm
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2761c69fbso4877321c88.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617271; x=1798222071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
        b=Mr0Y4Zzm5ypLt98OV3gKw6h5zNgcp0euAI1/MekIaYEt2rzPMsrwFi8XkKDi6AgSWn
         S0LyRPK+ISx0IdiWZRF0OGuAxJAegfFhuNTDDBdzI0VD//oNtVgzx9chukTxSvLfDlXO
         diFE7tjEIDyOSzDG26lOZSfpx0ojVRiwwCwwGb8m5/jOYYzzBtriZEoRgfrl22nZA3jS
         GhBB62Mp/bWYTqqHmBZJRwd6noh+xRHwfJ5fimnwrk6THTEqPhK9gqR99MJ4EpFFfjTr
         v4kjZePt78M6/wTprPGa4d46KHdNUPh/sC0jRQzWhKMBdh3G8xlACC5EOVb0OvohrNyP
         YNHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617271; x=1798222071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6u8Os/5LrfQx99dPqrNnoC+EX+xvu87ZCuynInYYjE=;
        b=qGSBuzPiURZSVVnr+WLlKRR84IT9VJvumef6MCTyKVvZAhGtt3hR2jWIpQv3xEfBFQ
         ImPNV6Pr7TVn6GRf5ceLntgAExZ0ReT6FCvLnJMLkUvRfb6fvZvRRxewBThk7iEt4X7C
         SCocj/bS0E+s4BB7KZIYmpfJas1HK1l1vLuMsO8KJgV/cDMWl1/pmfAG6XsEdIKCC402
         8D5N9xTPXLLUsB7T81y2AKqZrEG6+sLT0JuPjBRmelViQQrrRG9zBN2Z4bhKHoIVWate
         JlYj7dd/E0BYqSEnTs5cf8mve/3HfWyNgstOmbK08y6/1EAqvP6Q4lrmLxZU9sR+RRAn
         QJ5g==
X-Forwarded-Encrypted: i=1; AL+hErGGmifKGtUYKsTTQo02w5MlVCGwBG4s8g/ERTWLlNplLir1PO5HNjGl+bcwSphi4/dtKlQv0fg4q3UTQYeVi5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT8KYs9VII0kkubBIEK+UcC9Vzg2mLSgzfEelRDSG1qlOSGVb4
	nuc5f3PLrmbmxa1xNiIn4FWDOmzWYToH5GSCXjx1LoDrKE0Ynjp7JIaB1Qf9YCZmJ3E=
X-Gm-Gg: AZFdTZdw1ccof8tjMGeQw46LrybsyaFBS4jXXYhg/Y4k07hC3/cy2Y9k+cttylMzfkz
	HxKVbkXvdXJsnEOs/7WNtCDMOQLHxmF9ZtSGLZJlVCrjw5XkQoXGNZhbvvBRVlUgQsB7jA+SmSw
	6fF11g29ldmRkT4bLd1BHOR3EihhPbY2KqeJP4tFy3yxd6hGqmL3206y6iHTsAExfbSFL1MQRgr
	R+aXKqnBhgUGUWkXTylVN8/7mSX/ntUhY13PiHDggVVQBJRmqrhHFyNDclQlYWhKXWEE+MJuFkA
	BSjj4P2wdIL+bmrn0k6D5gsLpQlSOQbJO1cuYc0ckmT1q/TMwSDKjlwksbLfn11OTapXr04NDWu
	2W/TlxqUg9ziYjidfPk6epWJF/dWO/17nKxRCaXm9kLQnNaYgRPlUPmSL/ckh4wOfuu1fmJY2dX
	9lzbyfaboqBt5hmekbhSW+7mTYEpKjLw12ElQLhnaguq9ZmypDchb1ZJZjH2Rcr63qTuXHzy6G1
	L/PddwjCKlhJLBDrWkJVNSiTh837DRK2PCJjgOnlHVP5uASqLtOU+LdOMfiOF+F77oJwAqOpmyH
	XkhAeuTrPvSpuPxZlbhEUuaejuR/a4GhToi9eXMWSnqIxt/+o8m6msfi0QrMy6psp4niTcgc3hu
	5Epw6xabaUWIJ1+SGGN8ozcVc9aN7
X-Received: by 2002:a05:701b:54:10b0:15a:2b63:a0cb with SMTP id a92af1059eb24-1bc0acc8113mr6834942c88.13.1797617270799;
        Fri, 18 Dec 2026 10:07:50 -0800 (PST)
Received: from LAPTOP-U20H80Q8.localdomain ([61.1.151.101])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm27377785c88.3.2026.12.18.10.07.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:07:50 -0800 (PST)
From: Jishnav Somisetty <deepspace185@gmail.com>
To: netdev@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Harald Welte <laforge@gnumonks.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-bluetooth@vger.kernel.org,
	osmocom-net-gprs@lists.osmocom.org
Subject: [RFC net-next 0/7] net: check linear skb access and type Bluetooth reads
Date: Fri, 18 Dec 2026 10:06:02 -0800
Message-ID: <20261218180609.52-1-deepspace185@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A direct reference at skb->data can cover only the linear head of a
socket buffer. Total packet length includes bytes elsewhere. This
series takes up the typed access proposal tracked in KSPP issue 140.

For a fixed record at the cursor, skb_peek_data_as() uses the existing
linear-range check and leaves the skb alone. skb_pull_data_as() uses
the existing pull interface, checks the linear extent, and returns
the original address on success. Both return read-only pointers. A
failed operation leaves the cursor and fragment accounting unchanged.

The pull path uses a direct comparison with skb_headlen() before
__skb_pull(). Its size_t length is checked before any narrowing. The
non-consuming path widens skb_pointer_if_linear()'s length parameter
to preserve the width of sizeof(). Neither path allocates or copies.

Callers that need to read across fragments can use skb_header_pointer()
with a copy buffer or call pskb_may_pull() before taking a pointer.
Alignment, the lifetime of a borrowed pointer, and the length of any
variable tail remain the caller's responsibility.

Bluetooth is the first conversion. HCI event clones still include the
original header. RFCOMM still linearizes frames before handling them.
The Intel diagnostic conversion separates common fields from trailing
OTP information. The Qualcomm handlers keep the existing receive and
transmit ownership conventions. Once all callers use the old data
pointer where needed, the series marks the raw pull result __must_check.

I would appreciate feedback on the names, the read-only result and
whether the network and Bluetooth patches should travel separately.

Validation on x86-64 User-Mode Linux with GCC 13.3
  * net_core passed 33 tests, including the two new cases.
  * The extended KASAN and DEBUG_NET build passed 34 tests.
  * The Bluetooth ECDH and SMP self-tests passed.
  * W=1 and Sparse on 12 translation units added no diagnostics.
  * The 12 objects also compiled for i386 without warnings.
  * Local KUnit fixtures compared complete Intel responses and both
    RFCOMM RPN formats.

Hardware smoke test on the signed tip with a physical MediaTek
MT7922 (0489:e0e0) attached to UML over USB/IP: firmware loaded,
hci0 came up, and a down/up cycle succeeded. The final counters
showed 110 HCI commands and 110 events with zero RX/TX errors.
This did not test pairing or data transfer. Intel FSEQ and Qualcomm
vendor paths still need testing on matching hardware. Reports from
testers with those controllers would be welcome.

An isolated linear-buffer microbenchmark compared twelve alternating
pairs of kernel boots. Median paired deltas were -0.017 ns for peek
and +0.023 ns for pull. Host variability exceeded these differences.
These measurements cover helper costs only.

OpenAI Codex (GPT-6) helped select this public hardening project,
design the API, draft the code and changelogs, and run validation.
The prompts requested a production hardening contribution with
regression tests, a performance comparison and upstream review.

Project discussion
https://github.com/KSPP/linux/issues/140

Base commit 4ff805cf4b87a56b4ba4cf2f50df50ed9391edbd

Jishnav Somisetty (7):
  net: skbuff: bound typed reads and pulls to the linear head
  Bluetooth: btintel: parse FSEQ information as typed records
  Bluetooth: btusb: use typed accesses for Qualcomm vendor headers
  Bluetooth: inspect device dump control records without pulling
  Bluetooth: use typed skb accessors for HCI and ISO headers
  Bluetooth: RFCOMM: couple frame and control reads to their types
  net: require callers to use the result of skb_pull_data()

 drivers/bluetooth/btintel.c    | 129 ++++++++++++++-------------------
 drivers/bluetooth/btintel.h    |  27 +++++++
 drivers/bluetooth/btusb_qcom.c |  27 +++++--
 drivers/net/gtp.c              |   2 +-
 include/linux/skbuff.h         |  37 +++++++++-
 net/bluetooth/coredump.c       |  13 ++--
 net/bluetooth/hci_core.c       |  12 +--
 net/bluetooth/hci_drv.c        |   4 +-
 net/bluetooth/hci_event.c      |   7 +-
 net/bluetooth/iso.c            |   8 +-
 net/bluetooth/rfcomm/core.c    |  65 +++++++++--------
 net/core/net_test.c            |  94 ++++++++++++++++++++++++
 net/core/skbuff.c              |  12 ++-
 13 files changed, 289 insertions(+), 148 deletions(-)

-- 
2.43.0

