Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060246;
	b=V2sOShXNy/s3w70K7mYHZ8AIVOeGxKYunPX+KRpV4KzwaTTxqtgiFcZRv50UZ9xRgRam
	 7zCiQD91Xxyis+D2LY65tIUHlzTJf32A6DUMf9LNK06X+sHmgQi6fpc5TBges8qysrZwi
	 vAY/nfmUp6TpLyfLpjyKXsqGhFhZTnm00hq7mdrns5wVXcyfg0i/a0Y0UD3H8uuTV7RVA
	 Br1KTQK/xOpJx1BoNXu0gW8GJh79On9nrZQ/L6csh2+aT5mw9sYX0hH1pg5xRoVWiqwTN
	 xMn6AXgZVm0yVp9D+ZChqzwcpCa0MfDe1yrME7gsWrGsILMYQh7umMR4bvpts2+5Cww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
	b=v26QvaGwfSkCXxaOYuShEVjaCXN0MvdYMnYxE9MsNadcuoKUBNoKHy2TjgVrIlCeLgvD
	 YdFbOI4b9dNDYtk/Wr++0B01M9bgKKuKIkU5IaPkYbCExKQYyWr4bMStH49Y5o8Durxhp
	 7yhJFWhfR3MsIEmal46RceW90+rDhnvtQhEDq+pO+eFI8OB8eBwg22W/aAkr1kVX2S3ua
	 Z8cMW7nrt0v725fnIXmhcpvZxrdxU5yVrAu94DKVVfQyEOO3GHtjrcdhwN5edjy6Bl5Ox
	 uvhM0XQZ6t+Yjg20dMsOHX0zbpIv0q4EAY/sYtuhZzWnT+TM6gwARyfjck4PhoY2aOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFk/9VN0";
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B972606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 17:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B972606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFk/9VN0
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2dc1ac787so3389009137.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 09:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796060244; x=1796665044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
        b=PFk/9VN0MrFLFjneVRt6mDt3uGFwihJf6SeINI2c6QwIaKd69L6ZpmYzMssUMl8gBo
         dc+NfkBsiIf2aMUg2y3ZtXHqrwtvdQiXe4hhXKl+Cu13hHXrKzrxGeJzLlUXD0RDtawm
         Rj9aPL6DdjcdNSwGgLaqCAHMjHlHJYsWwg9UwLP8ELeSHwjDtl3hnh/oUGvIIEqQW1a4
         oI3G3htfW4MYEi2092iqiWDUi2E4NxhNkaEXal+w6+ou/aHDPcUpK2rumQ0GFGK211l2
         xHy/GB4bbxMRZxxQpjgolGDFVhtlpbKRQxx8jOabbzVrxVxDdejciIo9JDWRDNd2tJnY
         iaNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060244; x=1796665044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O0qqk/kSEIb16JKZLER0qxnLgmCs4BnrWxRc9CHpfXU=;
        b=hqC1ufV5rLFLUHN3rXd4c1xLV3zMhZT0HO6KALOmOtiQL5LM6skV9hygwWqUQnCYG8
         CajR+JjaHytwfjxn64qIUnq3atOm77dIK7CvdiFIw3vlQ0B+UcH9xSBKAEzQc3WARkbJ
         nzmm7ehjlplpDNR22iNicBWSYsxDWiTYjxXoiPFlfoDHib+RxDo4/3x3/n7pFlwDSbZ0
         fU8kjAVxVLtFyMBYhgcb8roJd+sxhwiNiXmv3J+tPrFNTsGV8y7YMJkyarDsD05KELqy
         qTQJiAkA9rzgtQTw8BMHxg5DL8gJA8yzBlQqUqgzbUAizOquNXxJDrjQAELEsxv/AZKF
         zdkg==
X-Gm-Message-State: APuU4Z/wL0lCw3dv1jU1bTDmIacD/DG9yguvolbigE0PC3wq4J8Ujo/z
	AySLI8hbRNwJEW+lSW5ZTmqJ9a08x8XLh5JyjHgZen3dNDWL+KamS7Sy
X-Gm-Gg: AZFdTZfD0OXo/D5tkvQ5uh3cNYuxVFfZnT9fSKy4Gyq9+l/K3Gbt1ai/bYBQMXd9ZyQ
	4pGl878D54qQdi86VRkcwiQ9RRetku2jQfsUu11nwlOd62A2Qw/92g6uMIUHZg45CZLF9mqCYGm
	Ikub9ECrHhvjA5bfTmB20U7S2tZdMRX1t+JBfCVE2URahZlpa7BwGKqfPoiByEIBfU6Q6DF0HF0
	Yvp1UWecZjXh1mVSMiMBpAJXZMd/6Se7MVUMu3D6hgWBAw275OGGcrBTTpLvDi4k1bpYRtHd/Jp
	xONIPs7e9KoYHUP/a1dHt8q7m0C+uNNwZg+Ikaq0GsOnD0asBhtyMLQNmmyjsPXKVnjwhuTK0Mr
	fAq8WQIi5lPXviDw23RcdBH9PofZSW9855xkaovYYIupd88I8lXeLGKK6Z+QTVzz19moPlg7QSx
	dHhsQF5H37ke80tiq0zNroxq/QuBrLuR/uoAwrkDY6Eol7ffHGmb67XFsLprXDgz3VOYn7unblr
	xR0AzuqdTxLzfJVR/j56UZu5jHjSYbrGq7/PmcypW4qT6sxndNF4jRW0e3l5WEkFP9sOMgOOAPQ
	jA5Zq1bli5KJ0fxYFkry+q1R4AmRyh5zUVSD+kGjrRBp5nMnUrxSN7w4/S4LYUdEKgl88tvCOAZ
	UKct+PsH5CY/c55N8O1LAB/IeXmUHkNXAW+Tb4BQ+IAuN2n+YkZJ2uM4+G8fT874qwcGRr8tVY7
	U0h4Q=
X-Received: by 2002:a05:6102:292a:b0:7a6:d11b:16ea with SMTP id ada2fe7eead31-7d73935fb84mr20532929137.6.1796060244510;
        Mon, 30 Nov 2026 09:37:24 -0800 (PST)
Received: from lvondent-mobl5.taila91cb8.ts.net ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d8dc6cfc97sm15226884137.5.2026.11.30.09.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:37:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: davem@davemloft.net,
	kuba@kernel.org
Cc: linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [GIT PULL] bluetooth 2026-11-30
Date: Mon, 30 Nov 2026 12:37:22 -0500
Message-ID: <20261130173722.334272-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The following changes since commit 4fe38719e6738feaa90486e36b0790dd5d960a96:

  Bluetooth: btintel_pcie: Fold MAC_INIT into btintel_pcie_get_mac_access() (2026-11-20 10:57:23 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/bluetooth/bluetooth.git tags/for-net-2026-11-30

for you to fetch changes up to 77bc0f253ff9fe1656f6e0fe9e9f5d3da91faf60:

  Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference (2026-11-24 11:54:40 -0500)

----------------------------------------------------------------
bluetooth pull request for net:

Core:

 - hci_conn: Terminate a PA sync while other PA syncs are open
 - hci_conn: Fix BIG cleanup while BISes are still bound
 - hci_conn: Terminate a BIG before its periodic advertising
 - hci_event: Don't report a cancelled PA sync as failed
 - hci_event: Terminate PA sync transferred while not pending
 - hci_event: Don't keep the handle of a failed PA sync
 - hci_event: Terminate a PA sync nobody accepts
 - hci_sync: Don't make a periodic advertising set connectable
 - hci_sync: invoke destroy callbacks outside lock
 - hci_sync: Sync to an RPA broadcaster without its IRK
 - hci_sync: Write the default page timeout to the controller
 - hci_h4: Ignore the RFU bits of the ISO data load length
 - RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()
 - RFCOMM: hold port reference during TTY registration
 - RFCOMM: Hold the listener across child unlink
 - RFCOMM: Close the socket before transferring its DLC
 - RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference
 - SMP: Check the key size against le_min_key_size

Drivers:

 - hci_serdev: stop write_work before closing the port

----------------------------------------------------------------
Cen Zhang (2):
      Bluetooth: RFCOMM: Hold the listener across child unlink
      Bluetooth: RFCOMM: Close the socket before transferring its DLC

Haoli Zhang (1):
      Bluetooth: RFCOMM: hold port reference during TTY registration

Leicheng Xie (1):
      Bluetooth: RFCOMM: Fix slab-use-after-free in rfcomm_dev_add()

Michal Dzik (2):
      Bluetooth: hci_sync: Don't make a periodic advertising set connectable
      Bluetooth: hci_conn: Terminate a BIG before its periodic advertising

Qican Ma (1):
      Bluetooth: RFCOMM: serialize RFCOMM_CONNINFO dlc->session dereference

Simon Mikuda (10):
      Bluetooth: hci_conn: Terminate a PA sync while other PA syncs are open
      Bluetooth: hci_event: Don't report a cancelled PA sync as failed
      Bluetooth: hci_event: Terminate PA sync transferred while not pending
      Bluetooth: hci_h4: Ignore the RFU bits of the ISO data load length
      Bluetooth: hci_sync: Sync to an RPA broadcaster without its IRK
      Bluetooth: hci_sync: Write the default page timeout to the controller
      Bluetooth: SMP: Check the key size against le_min_key_size
      Bluetooth: hci_event: Don't keep the handle of a failed PA sync
      Bluetooth: hci_event: Terminate a PA sync nobody accepts
      Bluetooth: hci_conn: Fix BIG cleanup while BISes are still bound

Zhao Li (1):
      Bluetooth: hci_serdev: stop write_work before closing the port

Zheng Shuhao (1):
      Bluetooth: hci_sync: invoke destroy callbacks outside lock

 drivers/bluetooth/hci_serdev.c   | 26 ++++++++++++++++--
 include/net/bluetooth/hci.h      |  2 ++
 include/net/bluetooth/hci_sync.h |  1 +
 include/net/bluetooth/rfcomm.h   |  2 ++
 net/bluetooth/hci_conn.c         | 38 +++++++++++++++++++++-----
 net/bluetooth/hci_event.c        | 27 +++++++++++++++---
 net/bluetooth/hci_h4.c           |  5 ++++
 net/bluetooth/hci_sync.c         | 59 ++++++++++++++++++++++++++++++++++------
 net/bluetooth/mgmt_config.c      |  8 ++++++
 net/bluetooth/rfcomm/core.c      | 23 ++++++++++++++++
 net/bluetooth/rfcomm/sock.c      | 41 ++++++++++++++++------------
 net/bluetooth/rfcomm/tty.c       | 55 ++++++++++++++++++++++---------------
 net/bluetooth/smp.c              |  2 +-
 13 files changed, 226 insertions(+), 63 deletions(-)
