Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861767;
	b=UMLwXArzhqmlqQCGMVHUSukjS6Tz+6kNpPb0Cgrg0hPD2WwybKf5RAckkNAH0ocVLKxp
	 v4th/kEco+hqIo3y2vr4pK4F4IJb98bJZDGnXlSp8yak7pfq7hEBFzwuNe2d68rxON21t
	 zU1lhgSR+te1NOfR4ypqCcC0m/4gyyLCstm5rZF19YUUXjoUEfPp/sgbGJVpeyDSGy08q
	 u+e0YJttXAzdEe99hytHjD7CIUpVT3yoRDLtJ4YJBZBIDIDBbJEoMPDvQxDAbAajJIqSZ
	 L9eHw2l00wSoyT/R9f0zDXxNpI4epAS2nbZGvnjO54TuGxleTDuDxANhdSmZi1a1ixA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861767;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MaU1qruoKfiZoNrXVP3iuX7CyogEFKZIah1VrHR8ZsY=;
	b=h1jNmZERXFUciS+B7t920VpP5J+3Q7kNlf8P9vU90yd88l34YH2Jt/mnyf7tSup6DLZe
	 41fhVqzHIE8hkoTrauY2Asg2yN9JGOr1p2k+OXWhi+oNHCOGoPjPSKhT89muLJPHUQYQE
	 E/bLPYLShOBoNqua4va0lTWoOyZUB5BuXgZvpoR+89rTRcMyfKCyaouqWgO0FT0lo+eKS
	 E8aGwLoe+w6ozZcnahNjTFOmiQwbcHg/gNq0gEywzlHQWCCsX0jPcepnPMYTI3FXktECc
	 ExDlRO3UA6jTx12hbOCD9iyMg+lnUB9dcLX8bpsCejFGj/WNVdXTd8o3x3bT1CIxoZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oQZYCX2S;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD26B606A31A;
	Mon, 21 Dec 2026 14:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD26B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=oQZYCX2S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=MaU1qruoKfiZoNrXVP3iuX7CyogEFKZIah1VrHR8ZsY=;
	b=oQZYCX2SKLgHJV+4g81RUqY0Ajcc9/M/gSmMRo4ylpTX+qRRT0Z3InbAmtDlon
	b3ofhfE3BgsVoytfxBqCkiZezdgO4kTlZVHlbkkjzFk0XXiajj3De/YCvwCrbx7w
	emDjDLX3GbD7yuNmfd/ygPlJ6cA32HPm8u9BwpIp9jJzc=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCHeCB_MSlrT7m+AA--.63704S2;
	Mon, 21 Dec 2026 22:02:39 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wC3oup6MSlruLMxAQ--.48830S2;
	Mon, 21 Dec 2026 22:02:35 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] Bluetooth: mgmt: deadlock cancelling discov_off synchronously
 under hdev->lock
Date: Mon, 21 Dec 2026 22:02:34 +0800
Message-ID: <179786175489.243262.6848034149942584182@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgCHeCB_MSlrT7m+AA--.63704S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxGF1xAryrXr4xKrWrZFWxCrg_yoWrtF4kp3
	93GFy3C3y8Jr43Gr9xXF4xAF18uwnrXa17tr43X3yrA3yFvrZFyF18XFyFvFyjgrZ7AF48
	ZF10q393ZryDCw7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWx
	JVW8Jr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	jJSdkUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQYICGsn9OU70AAAsx

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I found an
AB-BA deadlock in the Bluetooth mgmt layer when mgmt_index_removed()
cancels &hdev->discov_off synchronously while holding hdev->lock.

I am sending this as a bug report rather than a patch because
hdev->discov_off runs on the ordered hdev->req_workqueue and
mgmt_index_removed() is called from both device removal and
reconfiguration paths (including HCI_USER_CHANNEL and unconfigured
device transitions) where unsynchronized cancellation or moving the
synchronous cancel into hci_dev_close_sync() introduces new races or
workqueue ordering hazards.

1. Deadlock in mgmt_index_removed()
-----------------------------------
In net/bluetooth/mgmt.c:10080, mgmt_index_removed() requires the caller
to hold hci_dev_lock(hdev) and calls cancel_delayed_work_sync(&hdev->discov_off)
at net/bluetooth/mgmt.c:10108:

  Path A (device unregister / ioctl / config change):
    hci_unregister_dev()         (net/bluetooth/hci_core.c:2781-2783)
    or hci_sock_bound_ioctl()    (net/bluetooth/hci_sock.c:1332-1334)
    or set_external_config()     (net/bluetooth/mgmt.c:8608, 8625)
    or set_public_address()      (net/bluetooth/mgmt.c:8664, 8680)
      -> hci_dev_lock(hdev)
      -> mgmt_index_removed(hdev) (net/bluetooth/mgmt.c:10080)
        -> cancel_delayed_work_sync(&hdev->discov_off) (mgmt.c:10108)

  Path B (discov_off delayed work on hdev->req_workqueue):
    discov_off()                 (net/bluetooth/mgmt.c:1057)
      -> hci_dev_lock(hdev)      (net/bluetooth/mgmt.c:1064)

If discov_off() starts running on hdev->req_workqueue and blocks on
hci_dev_lock(hdev) while Path A holds hdev->lock and enters
cancel_delayed_work_sync(&hdev->discov_off), both contexts deadlock.

2. Why a simple change is unsafe
--------------------------------
1) Switching mgmt_index_removed() to asynchronous cancel_delayed_work()
   without draining in-flight discov_off() allows discov_off() to acquire
   hdev->lock after mgmt_index_removed() unlocks it and run
   hci_cmd_sync_queue(hdev, set_discoverable_sync, ...) (mgmt.c:1075)
   and mgmt_new_settings(hdev) (mgmt.c:1077) concurrently with
   HCI_USER_CHANNEL bring-up in hci_sock_bound_ioctl() (hci_sock.c:1336)
   or HCI_CONFIG transitions in set_external_config() /
   set_public_address().
2) Moving cancel_delayed_work_sync(&hdev->discov_off) into
   hci_dev_close_sync() (net/bluetooth/hci_sync.c:5956) is unsafe:
   - hdev->req_workqueue is a single-threaded ordered workqueue
     (alloc_ordered_workqueue() at net/bluetooth/hci_core.c:2668) on
     which both hdev->discov_off (mgmt.c:1645, 1756) and work items
     calling hci_dev_close_sync() execute — including hdev->cmd_sync_work
     via hci_power_off_sync() (hci_sync.c:6531) and hci_power_on_sync()
     (hci_sync.c:6151), as well as hci_power_on() (hci_core.c:942),
     hci_power_off() (hci_core.c:985), and hci_error_reset()
     (hci_core.c:1000).  Flushing a work item on hdev->req_workqueue from
     inside hci_dev_close_sync() introduces a workqueue self-flush
     dependency (notice hci_dev_close_sync() uses non-sync
     cancel_delayed_work() / disable_delayed_work() for power_off and
     le_scan_disable at hci_sync.c:5970-5978 for this reason).
   - When HCI_UP is already cleared, hci_dev_close_sync() returns early
     at net/bluetooth/hci_sync.c:5991-5995 before reaching the HCI_MGMT
     block.
   - set_external_config(), set_public_address(), and
     hci_sock_bound_ioctl() invoke mgmt_index_removed() without calling
     hci_dev_close_sync().

3. Possible fix directions
--------------------------
1) Use cancel_delayed_work() in mgmt_index_removed() and synchronize
   discov_off() against HCI_MGMT / HCI_USER_CHANNEL / HCI_CONFIG /
   HCI_UNREGISTER (and !hdev_is_powered(hdev)) under hdev->lock, while
   relying on destroy_workqueue(hdev->req_workqueue) in hci_release_dev()
   (hci_core.c:2811) for final teardown — provided no caller of
   mgmt_index_removed() requires synchronous quiescing before
   re-enabling management or opening user channel.
2) Or drop hdev->lock around cancel_delayed_work_sync(&hdev->discov_off)
   at the callers of mgmt_index_removed() (outside hdev->req_workqueue)
   while ensuring index-removal state prevents re-arming discov_off.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
between mgmt_index_removed() and discov_off() would be appreciated.

Thanks.

