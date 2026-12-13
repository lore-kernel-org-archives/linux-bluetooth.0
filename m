Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174870;
	b=SwFDbJzjIfQ05Fc0XUQ8jsreILxWgK/PMmPbuz9VNjlYbJDFWcozybhHXRj3MfeMn7I2
	 1L5VPnbnHraANLP7OvzDPhVyetBuKvZGvPZuMPVT7/r2q8aDBpWNmymEYVpIDIhmKBfyy
	 Iw9rjtgZK96nT0qjOZH8b73DpzgawO2sZom+GY1DULdGx2woNp2yK4kesqYmSD+VkFAyd
	 4pVvRDxbzbQ+FZJXadMaMyoUCdpHBQuXbWv2/Ff7MDV0TG5lIZHDm/wDGfrjP+rkJWWU1
	 JHuwHzYwfpd2abZErpdge399IQc1xszvuUv24ZPTmawvJXaNXEtx5gssbWhv16Dws5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YTPEKTUW/7iU/ngyRnll45DJhaU6SoIO+Wl/jxUQZ3M=;
	b=jmemmjeewcmLYX6K8u5ntEWsLSuNCm3WEb25Urk+yuFQbgu+6aVCxwf5rGfbOchroR2g
	 9ZMseSv2Mlt7ibDqCPruAgMScRxXcOfFS5LBtW6A151jFBlNZk84V0frOi+NYbcKVJbIP
	 rSnICAkDTXv0DZ5WLkVnxPZPJU29fPd8PNInZ++D1ZyGM31pl3EVpe/np264TPkwKdOZ6
	 bg+dzmoYoFib8OrUVFoXII8IBZUKyCUSefvcPKmJG4kEt5SPDV1xgjZDp/xpACnxp4hAc
	 fPjeau1yJcE5yvW17/JvoKYyk7uJDFq+tvWI0PoGRfLlQ32ngjLa4jD5/yHrW6jh7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNyUrEiU;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1B7606A327
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 15:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1B7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sNyUrEiU
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1287924f8f.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 07:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174869; x=1797779669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YTPEKTUW/7iU/ngyRnll45DJhaU6SoIO+Wl/jxUQZ3M=;
        b=sNyUrEiUyK+JubYDej8/+8HYhYyEL+5pBsfeULiwZb+K5HjwrcPC5HsuDbSn7msAp8
         9ESzPlvQI/3k4WeT+F7NiEd/hVHMz2wc/ZYUzOkpfelW7/27radDj5GBW7TsRO0rjWns
         3P0yMH/5VSV8zjnpcct28xWefNLQhGMdnMUcO2pAA3X8OtTdtFXnI+PBhfURCmFYWHSq
         ZswTWGjjsKnUEKwwrjeianKjLUIZE4YfIsr7KE+6XHnWgqGleZ9kT20+eDutNF+EYqii
         e7BfK1tI2qq23YQVCvb9d8HcvtrfAJOYEfqUfKNFV5n2iVwPtgfv+sxCktr1gsBBQ+I0
         G45A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174869; x=1797779669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YTPEKTUW/7iU/ngyRnll45DJhaU6SoIO+Wl/jxUQZ3M=;
        b=me8MBN9m9GNp+7sgCtuAgvQTab0MYS7ufBIKz8FhkuPKYaZKz+ZLDtlLQ8Yylppy0e
         gVIQr2YiZ5m7KIV4lRViFyTcHmAdetPcx2eyFexuKpy31+7sJH68p724BaLL2ILn7Tlg
         PE4EWkRrtu0QYlxOlkBt1yPoN5hLoDOIaxPPMMeWaV35Sw87qOi6tTlCCYNsANGMR5Pf
         U8fHi5C95W8UyugW6PHddwQ6PXRPsFlUSlvGSN05jKAQR4sKap3YI9b+HyyJZ8hYfUr+
         JNGDZ+JkozcJfdE4o0IuX5r3JUnxKLKosXP/STNWBGbJKampiMuJkg5O0TK9wDdevh8c
         FZRg==
X-Gm-Message-State: APuU4Z8sX1bgPrG6gqi/ruyQWvG+S+GujMcj6ZmdSNZbrmt1KhtfSGzi
	IeVKe/8ZqWqlOXV0jAMGWFD/lswanZOa7erqIan3WFxr/5stgr3/sgDCk/OLTLH6
X-Gm-Gg: AZFdTZfck99YMQnyzs3/Op+QrmFhFURGA6LNO9HbpTeKrv2I3kRujSDJofv+tV30ge9
	kk9V5ezlJColeo+RsljqvB7msMQwXLs0Ggdn3IOb1nQZivnEsh5r16d18kkQyGx02bdoXFToXE2
	vufsGQ7fV6DJUlsONVuWACy3oBji6siuldWDPzj5PQlfGeZIrUVdkZSaNvI5WVymk8xsfy8KEeY
	WODi0/0IVqJ4tJa7N5RlrJ4tjmw2tDotSLxkNxdJEDwQjuwJekYAeBtoI5Lr4zlHcCyIO8kFK7g
	EdxHcqtYTPfFkNp6hlkH9A7ztEMvfGmkYKp2zZSmlExAMds/WgQJ72r2yza3IDFFKvnJutImGTx
	THxLj7UVH7uOJvKLgw3OD8/4mlGOhir/DYwPdYEdZxDjIq8O2vdBOkxUBJot+qxkqQEf987ftb+
	6YQ5PEWxWVG/hsIuUF4oF6q2wCn565QRpu8/Pfzgo/m6iSyc2LsoR7PCWUEig9Uh5az7uP3ou65
	KdQI3V76q74pDf3d8eHIS6G7aj6bwc/rnFhP9JIwE17mheViOKSKo2/EBBibW3JI46U4Q15+YWf
	dn8xlgM+xqv8EWZOQB/RCo8Wqp3jJ+cPRED1r5t+cKf9
X-Received: by 2002:a05:600c:3542:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bc34d4c004mr88807805e9.19.1797174868488;
        Sun, 13 Dec 2026 07:14:28 -0800 (PST)
Received: from kali ([169.224.126.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm205851855e9.1.2026.12.13.07.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:14:28 -0800 (PST)
From: Ali Firas <alishmery18@gmail.com>
To: luiz.dentz@gmail.com,
	marcel@holtmann.org
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	pav@iki.fi
Subject: [RFC] Bluetooth: HCI event path waits on socket locks held by user space
Date: Sun, 13 Dec 2026 18:14:17 +0300
Message-ID: <20261213151417.139825-1-alishmery18@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Luiz, Marcel,

The HCI event path tears down SCO, ISO and L2CAP channels with
hdev->lock and the global hci_cb_list_lock held, and it waits there for
the socket lock (for L2CAP, the channel mutex) of the affected socket. A
local user can keep that lock held for as long as it likes, because
several socket calls copy to or from user memory while holding it, and a
user page backed by a stalled FUSE request makes the copy block. In QEMU
the hci0 rx worker stayed blocked for a whole 600 s run, and a second
controller stopped processing connections too, because hci_cb_list_lock
is global. Moving the user copies out of the locked sections does not
close this, so I would like your view on the direction before writing
patches.

Affected ranges and Fixes candidates
  SCO     v5.15+  27c24fda62b6 ("Bluetooth: switch to lock_sock in SCO")
  RFCOMM  v5.15+  b7ce436a5d79 ("Bluetooth: switch to lock_sock in
                  RFCOMM")
  L2CAP   v3.3+   aa2ac881ba1e ("Bluetooth: Don't use spin_lock socket
                  lock anymore"); the second-controller effect since
                  v4.1, 539c496d88f7 ("Bluetooth: Convert connect_cfm to
                  be triggered through hci_cb")
  ISO     v6.0+   ccf74f2390d6 ("Bluetooth: Add BTPROTO_ISO socket
                  type"), once ISO sockets are enabled through mgmt
For SCO and RFCOMM I built the parent and the commit: no stall before,
stall after.

Mechanism (bluetooth-next 683a8aa7362c)
The lock is held across a user copy:
  sco.c:1006,1056      sco_sock_setsockopt(), BT_PKT_STATUS
  sco.c:1138,1154      sco_sock_getsockopt(), copy_to_iter()
  l2cap_sock.c:962,963   l2cap_chan_lock() + lock_sock(), setsockopt
  rfcomm/sock.c:653,657  iso.c:2137,2146  the same in setsockopt
  net/core/sock.c:1313   sk_setsockopt() copies some SOL_SOCKET
                         payloads under the socket lock (e.g. :1410)
  l2cap_core.c:2453      l2cap_chan_send(), under the channel mutex
  af_bluetooth.c:495     bt_sock_stream_recvmsg(), under lock_sock()
The event path waits for it:
  sco.c:286            sco_conn_del() lock_sock(), reached through
                       hci_connect_cfm()/hci_disconn_cfm(), which hold
                       hci_cb_list_lock (hci_core.h:2314,2329) inside
                       event handlers that hold hdev->lock
  l2cap_core.c:2025    l2cap_conn_del() l2cap_chan_lock(); without
                       ca2c4c264986 it blocks later, in
                       l2cap_sock_teardown_cb() lock_sock_nested()
                       (l2cap_sock.c:1826)
  iso.c:339            iso_conn_del() lock_sock()
  rfcomm/sock.c:76     rfcomm_sk_state_change() lock_sock(), from
                       krfcommd with rfcomm_mutex held
Measurements were taken on bluetooth-next 2892a50b803a and on the same
tree with the fix applied (both before the 2026-12-09 rebase). The
stall, the 600 s hold, the cross-controller block and the SIGKILL
behaviour reproduced on both; the recovery and max_request_timeout
figures were measured on 2892a50b803a; the SCO prototype on that tree
with the fix and the prototype applied. The file:line references are
from 683a8aa7362c, where the cited locking operations are unchanged.

Impact (QEMU, uid 1000, no capabilities, no_new_privs, initial netns,
vhci controller)
- The hci0 rx worker stayed blocked for the full 600 s of a run (21
  hung-task reports); the duration is up to the user.
- A second controller's rx worker blocked in hci_connect_cfm(): 3 of 3
  runs each for the SCO and the L2CAP case. For RFCOMM, krfcommd and
  rfcomm_mutex blocked; the controllers did not.
- SIGKILL of the whole process group did not release it when the FUSE
  server is a thread of the same process (3 of 3): the copy waits in
  request_wait_answer(), whose final wait is not killable, and the
  thread that would answer is gone.
- What released it: root writing to /sys/fs/fuse/connections/*/abort
  (0.08-0.09 s), root umount -f (0.09 s), killing a FUSE server that
  runs as a separate process (0.08 s), or a server that negotiated
  FUSE_ASYNC_READ (then SIGKILL works).
- fs.fuse.max_request_timeout (default 0) bounds it: released after
  12.7 s with a value of 30.

Preconditions: initial network namespace; unprivileged FUSE mounts
(the user namespace route was used); a powered adapter and a connection
that fails or drops while the lock is held.

Levers, and what each fix direction covers
  lever                              copy outside   defer in the
                                     the lock       event path
  SCO/ISO/RFCOMM set/getsockopt      yes            yes
  L2CAP set/getsockopt               yes            no (mutex)
  SOL_SOCKET options                 no             yes
  L2CAP stream and RFCOMM recvmsg    no             yes
  L2CAP sendmsg                      no             no (mutex)
"Defer" is measured for the SCO option levers only (below); the other
rows follow from where the lock is taken. The SOL_SOCKET, recvmsg and
sendmsg rows are from source reading, not a runtime test; the recvmsg
and sendmsg rows also need an established connection to a peer.

Proposed direction
When the event path finds the socket owned by user space, record the
teardown and complete it from sk->sk_prot->release_cb, as
tcp_release_cb() does for TCP timers; otherwise tear down under
sk_lock.slock. For SCO this also needs conn->hcon to be cleared under
conn->lock before the hci_conn is freed, because socket calls can no
longer rely on lock_sock() ordering. A prototype for SCO, on top of
commit 2f6a5b3abac7 ("Bluetooth: SCO: avoid deadlock in
sco_conn_free()"), stopped the stall for the SCO setsockopt and
getsockopt levers (0 of 6 runs, both controllers kept working) and gave
identical results in a functional comparison of connect, close, shutdown
and timeout. It splits into four steps of 54 to 82 lines with context.
The prototype is experimental: I have not yet tested every
deferred-completion path, including the sco_conn_free() deadlock
reproducer, on top of it. I can post the SCO prototype as an RFC series
if the direction is acceptable. It does not help L2CAP, where the event
path needs the channel mutex that l2cap_chan_send() holds across the
copy.

Questions
1. Is deferring sco_conn_del()/sco_conn_ready(), and the ISO and RFCOMM
   equivalents, to sk_prot->release_cb acceptable, or do you prefer
   another way to take socket teardown off the HCI event path?
2. For L2CAP, should l2cap_conn_del() defer the channel teardown when
   the channel mutex is held, or should l2cap_chan_send() copy before
   taking it?
3. Do you also want the per-protocol "copy outside the lock" changes as
   interim hardening? Within the stable size limit they come to about
   14 patches.
4. Which tree for the stable-bound part: bluetooth.git or
   bluetooth-next? The L2CAP, ISO and RFCOMM option code differs between
   them because of the HDT PHY work.

This is independent of commit 2f6a5b3abac7 ("Bluetooth: SCO: avoid
deadlock in sco_conn_free()"): the stall reproduces with that patch
applied.

LLM-based tools were used for analysis and testing.
A reproducer is available on request.

Ali
