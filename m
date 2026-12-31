Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742545;
	b=2wCXrCgwpgWtIvh+gjXIcogY6cOnPcYQ57tzS/ox/jom3RMgnlFkO77xx2XCmPZov2XA
	 uYJcdihxOFtKSmCmHezq63/+59Zm+bk3G5PWlaJUOjnt30IsndG3XLph1H8QAljDKbVqt
	 brFv1D9nhwRJf0fswU4OIVxu25caZ74IbrxRCPHDEe0IC8KfcPzJebvQ9yqQwM6wu8WIO
	 mZgnYqxovn+L1QEfaGM9b8BogbVoC8i7SZg0iSHskr0BYYRuJvPdkSEvDdVQk6LrLQXn8
	 wBSQjv51kRC3o62b/Sjp2lMypae2ZvLZroeyN0v6IGhv25aQ7tHcJtTgQMgXaL7Pc3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=hx4UcGOt/NO93lcwLyWMPFIHY2w1viw1vVPK0DFFkdw=;
	b=Yvz7VSetJ0XsOyKqiaaW30LosyAqv9aM/eRH9w8s5qCHaJZVuASkZ6J3GP1fug4d0xMG
	 LJ/XXdRb31gG7al+ocAp/6MOSG+zplTXVOIj9KxWFG5CX/LVKy8omqNXsXGSzkm/5QdEj
	 ikxp2PU5klnpHveoilTeFSHbScZ6aFptwlrvt1ru/NqkxRC3RJav8Zazzh0rv2ltUjQxu
	 tpbj4lzBix+desq7jRCde5l4ve9vKsa/P18+wbrsz7FI3S89bQyDkzUXgWD553SL/HJS0
	 ODLVWAivcHmov5pWjf4zKvGCrsAQDkADZyTESUuFmQ6qkFb5GA4f+BZu5q0rjaIbYxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlAse+A;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB0E606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 18:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB0E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrlAse+A
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso5097934f8f.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 31 Dec 2026 10:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742544; x=1799347344; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hx4UcGOt/NO93lcwLyWMPFIHY2w1viw1vVPK0DFFkdw=;
        b=hrlAse+A2zQ5Fxh9gTff0T1THf5G+ZuAAoqU7isohO+kNh4dQYBaNzKXPVtVlxVeOZ
         fYGxv0757T8o/5qERGBaVfBrLyOqvMoU/f5B2mo/Vb7bI51+xhLf7OlMY6tGgRpEp1Eh
         Xfz1YLBa9ZBPqaXUNKCj6r+0OYcNUEfLFUgLoj56LvTF14by4KPtAAgb0bY8Rz+fUM0X
         pv0g2ofDgoUkK96xkwFiJ/53pzb45uN3h/fcsTW/E8djX6CVWFzzjX9BPLBxqnOGZvPu
         AZOlrY4qTaTwCyq40hRSO8M/FoxNqEsSzV/ht9va98Ino1yfKE0IWjwKS9EgrVnKW5G/
         EMpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742544; x=1799347344;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hx4UcGOt/NO93lcwLyWMPFIHY2w1viw1vVPK0DFFkdw=;
        b=c1s6KbxVlT7zMmBGxoZXQJOVRek26uRRE+min8V2gdmuX/Oq2XIowl4omglmzr6sKh
         pYjrKI/wSQcmT078z7WvfdfMOu5NxiWclu4XVEBBvlETNA/jb4dTlVEwc62NqdoawZsb
         kuzY+d0TNPGHE88DrMGHdhxwsvCkJEoFiXbdWw5KewPQSRmMROF3rzBt63efiykwNzcY
         wDWV4XV36K0do35fEXu/+5jrJXpL9DxTtKvnnvylzKhErei+CPELd+rxsGpcR4MHcsVE
         l47LsICumBTAa4pvonynt3HwE+RPpjUaaUvSR6AF3KH33Zck7Cx0VLsD2Ens9zPsM9NA
         /eLA==
X-Gm-Message-State: AB4q+uHA9ugPfFxjn7sDtsLZmeF7Utc2yzbJmv74HSOXRJli640KR68i
	xPPOgBweGda6HZtTFUjjIg7e//4oZ10ttO6yQL2Bchc3qRHbouwNSuWFmDyNjQ==
X-Gm-Gg: AZFdTZfXO7266rjyAoqC3MQCPEBF35Jrl2FeGPPC1d0WTJ1CiSHQFmU0RCRXHOqXKBy
	PTcziVomtyTXyqRm+qkPscXx6QJjCYO2nb+dJMQokaYKj1qy9961ZZvDsVDO739IT53IW7bNP36
	wphqUZ/0Vbmcq2xc0xTmOl9pTZCmGEa/HWDqcHF2Id4e+uxQi015uGNNEahc/z7FMIvNhXsRmvO
	xtxq1qRrzkXTbQp+b+0nMIFpgd1zxX+qsXRT+jrFdv+7FZp5v6wAXizrOZPxm9ctLDpLpcp7kco
	xzWJKnXEEal7yxdeT4c9MGpEpQdEMFmYO+c7I9dPckF1wafstVNvKr1uynhuHPwpBXN/MNMzzdW
	utDA3gR2kxKWAF4dt4c5ttJiE8wQbQKUQNI9HNYy2C2MpIurHQs8bLc0Lpo8n6ik5Q7jvEjqokf
	T4YpS4Dpwj7VTQ4Lkr1ZVEwRogKvVLBfSikikuqSTpysB9MJmjFQNjm+Qs8R8T6V7FXTpEmCLB7
	Gmwgf0OtCjfZjugu9pfrYUlkZ+Lxd6JleqXEk3Ke3oPKBgysp8GDsC/Wqt2JZKmvVdzZVZHRRBM
	HDtvYfG64y6q12/7p+Qh32AupggNIPl3s20fGdxMnGw5etpnHwCgtofxUP32nG5Rq5GadLMDqPD
	QkpsO1Go714yvJrNslQ2zfDQMpyzoE2f3M+igySOSXc9k
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr505152885e9.19.1798742543385;
        Thu, 31 Dec 2026 10:42:23 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1227729165e9.8.2026.12.31.10.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:23 -0800 (PST)
Message-ID: <0c570526581f8ad7fdf2b0623fbfd1476765821f.camel@gmail.com>
Subject: [BUG] Bluetooth: MGMT Add Device fails while the controller is off
From: Andrea Mastellone <artu72@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann
	 <marcel@holtmann.org>, Kyle Pepper <cochcoder@proton.me>, Weihong Guan
	 <weihong.guan@gmail.com>
Date: Thu, 31 Dec 2026 19:42:21 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (3.62.2-1.fc45) 
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

When bluetoothd starts while the controller is powered off (here:
Bluetooth switched off in GNOME, so the adapter is rfkill-blocked at
boot), every MGMT Add Device it sends fails:

  bluetoothd: Failed to add device 84:77:78:0A:2B:1A (1):
              Failed (0x03)

add_device() creates the conn params with hci_conn_params_set() and
then queues add_device_sync() with hci_cmd_sync_queue(), which
returns -ENETDOWN while HCI_RUNNING is clear (since d883a4669a1d
"Bluetooth: hci_sync: Only allow hci_cmd_sync_queue if running"),
so the command completes with MGMT_STATUS_FAILED. mgmt-protocol.rst
says that Add Device "can be used when the controller is not powered
and all settings will be programmed once powered", and
remove_device() already ignores the same error.

The params stay, with auto_connect set, so a device with a public
address still reconnects after power on. But bluetoothd 5.88 sends
the device flags only from add_device_complete(), after a successful
Add Device, so the paired LE devices keep their flags at 0x00
(btmgmt get-flags: supported 0x07, current 0x00). Without
HCI_CONN_FLAG_ADDRESS_RESOLUTION, after power on
hci_le_add_accept_list_sync() puts the identity address in the
accept list while hci_le_add_resolve_list_sync() leaves the IRK out,
and the passive scan uses "Ignore not in accept list". A device that
advertises with an RPA is then dropped by the controller and never
reconnects by itself.

Here it is a hearing device (Cochlear Nucleus 8, RPA) on an Intel
AX210. It comes back only when something starts an active scan with
"Accept all" (the host then resolves the RPA), when the flags are
set from user space, or when bluetoothd is restarted with the
controller on. btmon of a power on with the flags at 0x00
(30 December):

  19:54:34.329 < LE Add Device To Accept List
                 Address: 84:77:78:0A:2B:1A
  19:54:34.344 < LE Set Extended Scan Parameters
                 Filter policy: Ignore not in accept list
  (no LE Add Device To Resolving List in the whole capture;
   the device stays away for 60 s)
  19:55:37.920 < LE Set Extended Scan Parameters
                 Filter policy: Accept all advertisement
                 (active scan started from user space)
  19:55:38.132 > LE Enhanced Connection Complete
                 Peer address type: Random
                 Peer address: 59:36:CB:DA:0B:FB (Resolvable)

and after a boot like the one above, with the flags set to 0x06
(btmgmt set-flags) by our user-space helper right after power on
(31 December):

  19:07:38.775 < Reset
  19:07:40.090 < LE Add Device To Resolving List
                 Address: 84:77:78:0A:2B:1A
  19:07:40.093 < LE Set Privacy Mode
                 Privacy Mode: Use Device Privacy
  19:07:40.214 > LE Enhanced Connection Complete
                 Peer address type: Resolved Public
                 Peer address: 84:77:78:0A:2B:1A

The journal agrees: the device stayed away after every start of
bluetoothd with the controller off that I checked (27, 29 and 30
December), and reconnected at once after the restarts with the
controller on, which have no failures.

To reproduce without a reboot:

  rfkill block bluetooth
  systemctl restart bluetooth
    -> the four "Failed to add device ... (0x03)"
  btmgmt --index 0 get-flags -t 1 84:77:78:0A:2B:1A
    -> Current Flags: 0x00000000
  rfkill unblock bluetooth; bluetoothctl power on

If before the unblock the flags are set with btmgmt set-flags -f
0x06 (it succeeds, and get-flags then reads 0x00000006), the device
connects about a second after power on: Set Device Flags works on
the powered-off controller and the flags survive the power on.

Possible fixes (none tried):

1. add_device(): when the controller is not running, skip
   add_device_sync() and complete as on success (device_added(),
   device_flags_changed()). mgmt_power_on() already calls
   restart_le_actions() and hci_update_passive_scan(), which pick
   up the new params.

2. hci_le_add_accept_list_sync(): a device whose IRK is known but
   not loaded into the resolving list (flag missing) cannot be
   found through the accept list. It could take the same path as
   the !ll_privacy_capable() case of 397464709a20 ("Bluetooth:
   hci_sync: scan unfiltered for host-resolved RPAs") and return
   -EINVAL, so that the scan is unfiltered and the host resolves
   the RPA.

3. BlueZ master has 66f54eda3 ("device: Set Address Resolution on
   bonded devices"), which sets the flag on the stored devices
   after Load Connection Parameters, independently of Add Device.
   Set Device Flags works on the powered-off controller (above),
   and its current settings include ll-privacy while it is off, so
   from the code it should cover this case; I have not tried
   BlueZ master itself (we run 5.88 plus the ASHA commits of
   master). The failed Add Device still drops the device from
   bluetoothd's connect_list.

Workaround: btmgmt set-flags -f 0x06 -t 1 <identity address> after
the failure, or restart bluetoothd once the controller is on.

Setup: Fedora 45, kernel 7.3.11 with bluetooth.ko rebuilt with two
patches (the L2CAP ident 0 fix, now 215f422f72f0 in mainline, and a
CE length module parameter for LE Connection Update; neither
touches add_device() or the accept and resolving list code), BlueZ
5.88 plus the ASHA commits of master, Intel AX210
(8087:0032). The functions above are the same in bluetooth-next
master.

Thanks, happy new year,

Andrea
