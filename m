Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003549;
	b=h7miHZjAsUKDTOT+H1wslixQG2o46Yedg267D3nAjjOyWNJTAOi/SMhzKvWwJ4Vq8cge
	 lv5OgmJK5Zmgtw816M1RBOxE2KrpWF6r7AGFfUfI3ZA9qeNDaaHzpL0oLrmsEF98izXp5
	 fTecsGIeMWAchEdAEbPdF4+oMwAhiZHwq6b+B5Q4XTwEFlSJpjH4X32C0WId9A5VKVwud
	 Vii98VFppUWDcXiUf/nk7ZUhNVr7pBJehomcf7Tavujw5q9l/w5iTFRel/pQ6ZxfO3RNq
	 aAA4TYLPTmjsLp3ArdhxTIZeoROUK0Ej4d/boLeNPqtiAVDMQr4HKYkKq4mkcNu+XNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=3cJkw7A8XNlWnegi8CkRYJl1xLUq8Dyxa7+ksAHGO20=;
	b=FpppaBR1MZQepLeZxn+Z+z0VDrDR6yLKBD6Qy4jarO4KDqrt3nU22qOepnVKqmZhse5w
	 pCA92fmctLUhZECWMahin8MOj2bRaFzu96hyrGN76ItgZNUnfH/EM0F1N0AOEiTREi4iE
	 zlkOLapqMF8WhUnSWuPDngn25UAchEPs2TQG0YcRV9dQ6YTinItvDQrN1h0TaWssUV7eP
	 iqP20ny1bFZ+uNUrxdQ0LyMATqIAcGCwRxfZQKl8jfbMlS4PgnxpaIeEtwDiUmwp6Aq9Y
	 0Fc1mliykQ13NWftNJppu6mFkW8IrsF8wLF9xfVcq/52uiGuug9F6x1cPRTmMRh2kKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWEU9eDt;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD405606A33A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD405606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWEU9eDt
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso524370f8f.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 07:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797003547; x=1797608347; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3cJkw7A8XNlWnegi8CkRYJl1xLUq8Dyxa7+ksAHGO20=;
        b=LWEU9eDt7CGGY/NqYOZRI+9AAR3sUIby26uQyJ1JSHKvg5nGd5EvPZ9dqZ5+2VeWoH
         VOxSJNodxv32HLVHibeMbZ5pbvE/Zp0iEi8xZcwET6fS4MgeQ6dP3lsl70CMClCmX7FO
         JNbQ8IfvdXmiQyZqnYoLXfSZgx2+XLV9fXNaN+aG5DVZrFuv/mF4mp3YXTtxKepgJq12
         /T/B79bbNVTYIYtAoF5dnlnp7UQg9uXceGJC/C0BOyJ/A3xctKkrAg/CzK5DpP4hrWQI
         y0FfVsoD2ivFY61dO5v6Uf9fdCDgL49UG013Mn7a0diTpmAkZevvlhhcXj823IH3VX6R
         NeVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003547; x=1797608347;
        h=mime-version:user-agent:content-transfer-encoding:content-type:date
         :cc:to:from:subject:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3cJkw7A8XNlWnegi8CkRYJl1xLUq8Dyxa7+ksAHGO20=;
        b=Ore+wlLMBCBWzRCYE+lsUHH4K/dUOtkep1RkOQ8zxiry140v9BKaQWNSscfb6C/hcN
         APFdpwQvNYP07ri+IeAaD0xUWVNNOZJG7meFIBlx1moje2+v7PIX19DDGkq6RxQXrhIU
         xHemJ+qMHFQH3XsxaoMhk1XSPLglNHugtqlyINMs2ygTxE+R+fhY9ew4WUkjpKeFDnrx
         HnFbMHeS3L1CYaSKxBPTnWNc3oa6RMk6Kq6QlXCkF0rj6lnd1MSUWPOAQTK5DVo65spK
         nzhPBNen9Lxk+eSGHEVnX4lhD85FfnqTAK6VFTLlxIfvsW8a8iwLLlaC/UaSo9kW343F
         1YJg==
X-Gm-Message-State: AB4q+uHyf5PAE/Obq5jG6RZ3DpmDmnyUuXVSWgAVwN/8CwyYoi1D3Mov
	tS2WdDLikJQBg9ATGs8HvZfe/MRVS8QtFD5usaigJofsGJn+nmB4Rf92jpqc8G1M
X-Gm-Gg: AZFdTZcH7AgMVrYnngrDvqpMTaO9mYuNgWXGK5BjYwWw4/ht0UQzAeTJY+CJpOF1oy4
	XjjfW10mae+nHXsN7PHeAs+y8JaNC7DQZx+LV2N2xZ3oKcfgW0QJW9caV2Rr/8Db8E1e3NgYNce
	0/epfwZ3m2EysRiU5RcSpRK1Ot43AIOJgIn00S4L0mpPH5IzYDRLe2sV1yKeZCPieDyTkq6RQDE
	2C+fmDVy5CXvXxBXiqlsW70u0uTlGJxhb4uwNNu82/ehsZNYf8HEZLozKZUvIyGrIqF5PVg1gSy
	TL9+LLCPz2vXCapNPU91BYH0HE7BjgDzGVNHBq41OhGAhTwQ2EBeKd1Za6RkQ4IaGcxLsOCCL9i
	9h/aEtNWf/qSTpvGFONcZqDSelnQjVo72sPNU945sOwrlk5SyupaGN8egz5eNmO0/yN8kQDGyR6
	RjzHJo8fsCg0CRac9w8Thcb9c2iwHFOn6SP5gcDcybCCaZZQV8YTvBsfsPAqtg1iV94mLUpQRsv
	ZqdBEeJogUhBB5NnVyWQNKfrvSAfxrOUNKFdA5cuxNSJqHG9WycdEDYBdK3pruM0slpazSnnzzo
	17Kc22XgoxqqK+03tft52WGzedpi0W+dXXlLoiTUxPttDboGy/NaAjDrUuvAZm0a6i19OKSvNvT
	RcLYXr47SutqyWjFX/nYVtH3+Nrs/QJxnwNRszeNpmZygag==
X-Received: by 2002:adf:f5c4:0:b0:48b:1a0:5630 with SMTP id ffacd0b85a97d-4e33faca181mr4130524f8f.41.1797003546898;
        Fri, 11 Dec 2026 07:39:06 -0800 (PST)
Received: from ?IPv6:2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab? ([2a07:7e87:399d:0:3f95:6cc9:d6ee:70ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm8008910f8f.39.2026.12.11.07.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:39:06 -0800 (PST)
Message-ID: <6530efe818eb4ebbd3b50ef77615373e73862a3c.camel@gmail.com>
Subject: [BUG] Bluetooth: Command Complete of another command ends a pending
 hci_cmd_sync wait
From: Andrea Mastellone <artu72@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann
	 <marcel@holtmann.org>, Lee Jones <lee@kernel.org>
Date: Fri, 11 Dec 2026 16:39:05 +0100
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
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

I traced a case where the Command Complete of a command sent outside
hci_cmd_sync ends the wait of the pending hci_cmd_sync request, while
that request is still waiting for a specific event. It happened while
two LE hearing devices were reconnecting (Intel AX210, kernel 7.3.8;
the functions below are the same in bluetooth-next 91f66e3a924e).
Two different commands did it in one run:

- Write Authenticated Payload Timeout, which hci_encrypt_change_evt()
  sends with hci_send_cmd() for the first device;
- a raw HCI command from user space (LE Set Host Channel
  Classification, sent by hcitool from our helper; the helper no longer
  does that while a connection is being set up).

Here is the trace (btmon, plus bpftrace kprobes on bluetooth.ko).
Handle 2048 is the first device and 2049 the second:

  17.318131 > LE Enhanced Connection Complete, handle 2049
  17.323206 < LE Read Remote Used Features (2049)
              hci_cmd_sync, waits for HCI_EV_LE_REMOTE_FEAT_COMPLETE
  17.326113 > Command Status: Success
  17.343129 < Write Authenticated Payload Timeout (2048)
              hci_send_cmd() from hci_encrypt_change_evt()
  17.346114 > Command Complete (Write Authenticated Payload Timeout)
  17.346123   hci_cmd_sync_complete(result 0, opcode 0x0c7c)
  17.346134   hci_conn_timeout(2049): state BT_CONFIG, refcnt 0
  17.346135   hci_abort_conn(2049, 0x13)
  17.358134 < Disconnect (2049, 0x13)
              hci_disconnect_sync, waits for HCI_EV_DISCONN_COMPLETE
  17.361113 > Command Status: Success
  17.419093 < LE Set Host Channel Classification (raw socket)
  17.422114 > Command Complete: Success
  17.422124   hci_cmd_sync_complete(result 0, opcode 0x2014)
  17.422144   hci_conn_failed(2049, 0x13)
  17.422146   hci_conn_del(2049)
  17.495119 > LE Read Remote Used Features Complete (2049):
              Connection Failed to be Established (0x3e)
  17.496114 > Disconnect Complete (2049): reason 0x3e

This is how I read it:

1. The pending request's Command Status leaves HCI_CMD_PENDING set,
   so hci_send_cmd_sync() does not replace hdev->req_skb when the other
   command goes out. In hci_req_cmd_complete(), that command's Command
   Complete matches hdev->sent_cmd, but the completion callback is
   taken from hdev->req_skb, which is the pending request. So
   hci_cmd_sync_complete() ends the wait with status 0.

2. For LE Read Remote Used Features, this means
   le_read_features_complete() drops its reference before the features
   event arrives. The connection is still BT_CONFIG and nothing else
   holds it, so hci_conn_drop() schedules disc_work with a timeout of
0,
   and the new connection is disconnected 12 ms later. The comment in
   hci_le_read_remote_features_sync() warns about exactly this.

3. For the Disconnect, hci_abort_conn_sync() carries on before
   Disconnect Complete and deletes the connection. The Disconnect
   Complete that follows is ignored. Since this is an auto-connect
   connection, not an explicit one, hci_le_conn_failed() reports
nothing
   to mgmt. bluetoothd had received Device Connected at 17.318 and
never
   got Device Disconnected, so it kept the device as connected, and
   nothing reconnected it until the adapter was power-cycled.

Step 2 needs nothing from user space. It only needs one LE connection's
encryption to complete while the next connection's remote features
read is pending, which is what happens when the two devices of a pair
reconnect together.

In an earlier capture, without the trace, the raw command's Command
Complete arrived while LE Extended Create Connection was waiting for
its connection complete event:

  26.994816 < LE Extended Create Connection (second device)
  26.997782 > Command Status: Success
  27.033073 < LE Set Host Channel Classification (raw socket)
  27.035783 > Command Complete: Success
  27.035823 < LE Create Connection Cancel
  27.040800 > LE Enhanced Connection Complete: Success, handle 2049
  27.042782 > Command Complete (LE Create Connection Cancel):
              Command Disallowed (0x0c)

In that case the host never disconnected handle 2049, and the
controller kept the link: the device stopped advertising, and every
new connection attempt to it stayed in BT_CONNECT until an HCI Reset.
My reading, not traced: the create's wait ended early, and
create_le_conn_complete() dropped params->conn, so hci_conn_timeout()
called hci_abort_conn(). Then hci_conn_set_handle() refused handle 2049
because abort_reason was set, so hci_abort_conn_sync() failed and
deleted the connection without a Disconnect.

Lee, I'm Cc'ing you because "[PATCH 7/9] Bluetooth: hci_sync: Validate
conn by pointer in hci_abort_conn_sync()" touches the same path. I
don't think it covers this second case: the handle is never updated and
the state stays BT_CONNECT, so the new disconnect branch is not taken.

The first case reproduced on the first attempt with the old version of
our helper, which sends a raw command at every new connection. I can
share the captures and the bpftrace script, and I can test patches on
the AX210.

Thanks,

Andrea
