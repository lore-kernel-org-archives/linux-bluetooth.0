Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276338;
	b=I1TMfxwD3j0k12W+AoiV6bpaS/nAROYNSk8WML6+rdCJHQmgQaQZS2bn6PKRgJohB5g9
	 23UFqfNCvQAU0qpEbB6YXFk/L9Ba1e3R2Lkr73evZtEIJLX0sGHZHVpd8H/3wSi6AOmGT
	 u/eMDTxx/wLCJ9+vBYqhpvIQ7gQw0nwvLKqD9Fxn3ElMPUkbcnbJPt25lwibLeb55CPwr
	 7V9nNAeA46R7tPnK5x7A4pua/qGf0OB5WTgSnZNo/MBBAQXva8s5l6p4M/1+8Q3eEBKDJ
	 9ofpwoQYdWuicOQKHArIG2aC5fPPLTKgP7plsAznB9seNYnTDIjTDtgIt1d1Mpa0tAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FyurvrEtcXo5bawA9U2cvoLNZGLo3Q1rKNEgEhxEcqg=;
	b=nx7hBmlaX/qFrhMxRYEOwYODs24cN0VjzcAiuCi0bGw4/f7iL8cEngF0BmCuwEMuYJdY
	 oYjslcdVHn/mvuhq/wQShGyzGYLa3XqdlXsCxJo4FrI13jp6d5ghGVmHbY6LXrHvl1Bj3
	 jJoakN/l2ARzl1MeoNGN6PvWvSBTUgRHriHvmM6/chzdMwg1dMvVX01vrQZ9ommz5BANG
	 NNC3kCwdlnBLzuHrDwucJzlOxFf5Q5IQXqLrFl6M1ju8CvhHvycgXHxdTtAV1r2kvhqUT
	 mifyWk9sQvoXFjZk/+Jm/eyT+vLMKCh+WPmO30CNZv28NoYQDwJlXxPWbppEddIroRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O/BA28h1";
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BDB6606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 19:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BDB6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O/BA28h1
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-99e81f5ec91so2208527241.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 11:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276337; x=1797881137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FyurvrEtcXo5bawA9U2cvoLNZGLo3Q1rKNEgEhxEcqg=;
        b=O/BA28h1fISq8HrQpJgsGqzLqKrgxpdgndOMtJ6dWZpfIBSmQpIKvw1M8fow0c7QqG
         w1FsQW2XaPd2K8xCqbpslrQL6q8jsXHJ9VoN/v/MU9IZ5EO0I+bX0ooe7gG0PVXXk2ow
         YfX3bwdDOI+F9M3X52XZNBgs2azVqRjMVrbdDEP+X9MM1T92d6D1jBi+2o+QZmxjKC6u
         ttwW2kC6+awnP5YWSVyvHGx0NPHmWoOSLXY7eWBU1ESuuVR+7hjswNt3RiBNDpkbawm+
         VNKAUJB6V9EpoBXd5G94Zf9/ulGb/FSx+xCa89yhDJMJHQFn+Bo4t6M48qBbWowAEjeH
         3iyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276337; x=1797881137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FyurvrEtcXo5bawA9U2cvoLNZGLo3Q1rKNEgEhxEcqg=;
        b=SYNnA2HZNWo6C4L6XeaRDaN1znxTXF3v60ywMDqUSzeZ5vAy1xTaVJ1drIY9zQmCq7
         k+CE20qRqxoa+HpFeT9bLZkgN7EU3ht5Br+az03Ss58r4MCGEXfds8xUtpQ0hvk2eG1S
         tdvjt7+f7/NVdZBimfNAMJd0a0HoMATVZX1+3fOyoIZnwQtG4i3tM42z1qneR9izARCE
         AB0rYIpVjw4wMOk4PgOXcQ5cKPHDqq43UpSeBY9HIduLXONRkpfXzZXnHEagynaHQMS+
         beWAJXnY2VWfjHZbPqIirw67FK71kzHGsdbttm1ok5U7dum4BZQjzHEpn42FqSDSVr+L
         S56g==
X-Gm-Message-State: AB4q+uGpQQCsqFlFmfkkc+DxPH8zf8ymoQr2H5eObqTmpPLdDKQdRpkE
	kZ+w0aXREzTFuwru4MDdLQFztWQUUGhHAK9y+IUBtfXCga/ZO0Mj+50RH1RYl7ra
X-Gm-Gg: AZFdTZcEZnJQYKFQpJ5EdDAGhoz/5B/8U41OFjxfsflc1QiQfcvc0YAT52Nan/U2aZq
	p2lC3wQ+6+sbGoVx0zrrgF+2nu/2gXUbqRMUhucdI6M0Y3T0Ek3EMbJUBeyoNMunqKJtFUH0yFM
	w9bzUf2Plk5M4fFGEsBCKvQZiYtEQlL8406DvHsD0weaYZbq+2UoqHusJTwTP8X+rQMhT5vy9o4
	HjGPlrwrDb9/COPgQh6JwVWOCP8N5J4tzs3SRUli2fRteANgnKDkESc9r0lKXvELHYk02bRo283
	ruikV7T9hxO6D7+bk5T58EyZKROE5aJCMkGmOFNnFEmubEX+l8i8Q0zI4YDUO337uxR11VEn+by
	tmqdZJH3+Db6z0nXf1SvrZAoWgWNuckrCnw22Idlu15VT4Jzhwgu+X8+4Rtix+QhbaDHvQ+3LN6
	tjjnsnwtHjJSdbIfSYHJyRMBwrluTk1ypQJ2Jqx6SmJ5dwXbYhxIbgY+qUs8upYqhPZAYUmPcty
	W7ZKvMHb4C8AUphWz2kZQzdGuk4UqMh8V4OGnEtbRidDyUg6Ym/s5qJRHwc0DWLkjGNEPmWV2lN
	RCkGX+aTlgv/WZZBXZiCpU9M1oPKvsHOvEtsQETplf2LagrRWkIoLAOII9myh19XydJ5/gUs5Pk
	Kvt72QdfR3dHt24bcKem8YxjOr0uPqf+cZUJWX83YKJFUL73WsCMSuso=
X-Received: by 2002:a05:6122:288c:b0:5f0:464f:32d3 with SMTP id 71dfb90a1353d-5f180284d22mr3840798e0c.11.1797276337301;
        Mon, 14 Dec 2026 11:25:37 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326f9sm2109327e0c.3.2026.12.14.11.25.36
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:25:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 0/4] Bluetooth management and broadcast sink fixes and tests
Date: Mon, 14 Dec 2026 14:25:23 -0500
Message-ID: <20261214192527.1170503-1-luiz.dentz@gmail.com>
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

The maximum transport latency and the retransmissions a Broadcast Source
sets up its BIG with are not sent over the air, so a Broadcast Sink
transport has no meaningful Latency or Retransmissions to report in its
QoS. This omits them and documents it.

It also adds iso-tester tests of a broadcast receiver on an LE only
controller using a static address as identity address, with and without
deferred setup. A new mgmt-tester case lets discoverability expire
while suspended and checks that advertising resumes with an RPA and
without discoverable flags or Inquiry Scan.

Dependencies, kernel ("[PATCH v14 0/3] Bluetooth: Fix discoverable
timeout and broadcast sink QoS"):

 - "Bluetooth: MGMT: Fix discoverable timeout not disabling Inquiry
   Scan": the new mgmt-tester case requires the timeout update to be
   deferred until resume and the advertising address reconfigured.
 - "Bluetooth: ISO: Report the QoS of a broadcast from its BIGInfo":
   without it the new iso-tester tests time out, as the sockets of the
   receiver are looked up by the public address of the controller.

Changes since v1:
 - Add a mgmt-tester case for discoverable timeout during suspend with
   limited privacy enabled (patch 4).

Luiz Augusto von Dentz (4):
  doc/org.bluez.MediaTransport: Document Broadcast Sink QoS entries
  transport: Omit Latency and Retransmissions of a Broadcast Sink
  iso-tester: Add broadcast receiver static address tests
  mgmt-tester: Test discoverable timeout during suspend

 doc/org.bluez.MediaTransport.rst |   6 ++
 profiles/audio/transport.c       |  17 +++-
 tools/iso-tester.c               |  53 +++++++++++
 tools/mgmt-tester.c              | 146 +++++++++++++++++++++++++++++++
 4 files changed, 221 insertions(+), 1 deletion(-)

-- 
2.56.1

