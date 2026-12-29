Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.48.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508660;
	b=HHatwVnzzMu1dyATuubYKkUCY91mONxNEZ1RfKFyNMf2X78T5DqzfFHSn9y2GaVx67Su
	 zZN4GC4L8qPvC3yTyWo58BepOpLf9iMP5kG2toU0uRI6TvS0Z4SYgnO1xBWmjXbp/YUr4
	 69dVBW7Iq+nXJdtwuQZMkPAlcIvLyHSiaSIoXMel/nkZE5fxa0AndIThoLdhXct9+rKIX
	 MtCQH5CSgVAnLeg99yqatjqswM1FSJyNaTorrxl0fUl/AaEK9wYApfOQoo8S7A/OmRvQu
	 UzNYV3Sn6YLlfcIKgBH52tdLEI3VVE+md9hKqKfubQOgWbPnJ0hfU4q0RRWRT9hssmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508660;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Mailer:From:To:Cc:
	 Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:
	 Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=WJ8ISWaZReDZcxAPZAJao1CpSJUr5ASRlR+vilPn+CQ=;
	b=YGUbPYwW8UxuoI87D1bbZCSbgZhREQKAHfXAIXIo5ACc8VTYUjc0KZa/5EzZ2C4A1GgG
	 rcXYkJnrBsd8jGzZyZewXp0x5FUXfm2QDC4JE0t7PN2Z3JwVjUSl+l2ecjOkLqT12DPr9
	 LpV2dSR8n0KkK+h2eOjZC+uTLZECehu/aBPExMKCSY7r/ynNwkWUHHFRTtqBTfP2749B8
	 zod0ycLdQyRRfd8EsUgI4SVUGHx0e3o3Ca22paZ4ZU5oKxRbReoDzJ0NJGcJF6khs7D7T
	 rJ4BlJ/z0xfulRtk+VAfa84WovqCWtJlZsWINrdrCvHGKKvYeFDQHfg2OMFVUkLkHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jarrah.ca;
	spf=pass smtp.mailfrom=rsend.jarrah.ca;
	dkim=pass header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=L0N5FFZ3;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rZb8fjDE;
	arc=none smtp.remote-ip=54.240.48.185
Received: from a48-185.smtp-out.amazonses.com (a48-185.smtp-out.amazonses.com [54.240.48.185])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2823F606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 01:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2823F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jarrah.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.jarrah.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=jarrah.ca header.i=@jarrah.ca header.a=rsa-sha256 header.s=resend header.b=L0N5FFZ3;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rZb8fjDE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=jarrah.ca; t=1798508659;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=55b+badB4Y9yY54vW8V/0fNZkqtJJO9rWkXIgccILZQ=;
	b=L0N5FFZ3iEDb9YDj0ge6SEgYYwhxpLasEA3BXft5McmPNkKLAALBuhCqsZMT3t9d
	UFDgNw7OSJOTuL7hJCWxMlisKmZMWIWUsnqbQWr8EylWkiUB+2Kcq1DKUG6sFGxr/px
	F5JGAdJJS0NaszrX7WjhpmWVwAsGpYGWSLdM5Mhs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798508659;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=55b+badB4Y9yY54vW8V/0fNZkqtJJO9rWkXIgccILZQ=;
	b=rZb8fjDE4xbO9gi1XrQ7iTDvLKON/QvHJd3ia2gktC1J/NTG8d1IhH7wjbXUaGFr
	L+zHplWsCtFeCEf1kg/Gpa9WnUwuArUZTC/rY/r+3VJMHOw0QqoPvoutwlofukZzvim
	omqkbRWk8doMJjAPZ652ZrOCmmEuLHEIW4i9ka1I=
X-Mailer: git-send-email 2.43.0
From: Jarrah Bloomfield <bluez@jarrah.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Jarrah Bloomfield <bluez@jarrah.ca>
Subject: [PATCH BlueZ 0/3] Fix characteristic discovery and output on
 Roland BLE-MIDI keyboards
Message-ID: <010001a2bf784113-1726e11e-a617-4008-bac7-f1ca52c60fa3-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 29 Dec 2026 01:44:18 +0000
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.QlEIz1dpwWdVJProZ9oteN00OC4RP4aREVQL5JIpKhreRJ8aLpWI3Q2r0qCOXrPwnNwrJBdLydH72SKd0bSoxT9BYuiPd1Nho6YZlP1oaq0yp06Uk3q7rhcZRmi2vZb2ZyeMBFd3nW/BaTkl5DaXnpLnsdL9E8ECqiylNK5jy2s=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.48.185

Roland's BLE-MIDI keyboards (seen on the FP-E50 and GO:KEYS) answer
characteristic discovery with a Read By Type Response that mixes 7- and
21-octet records under one declared length. When the payload divides
by 7 it is sliced at the wrong offsets, the BLE-MIDI I/O characteristic
is never found, and the MIDI plugin fails with "Failed to obtain
characteristic data". This was first raised on this list in Dec 2020
("BLE Midi problem with mixed 16/128Bit UUIDs in characteristics"),
where validating the response was suggested; patch 1 does that, and
falls back to the previous behaviour when a list cannot be split, so
compliant devices are unaffected. Patch 2 adds a unit test that fails
without patch 1.

Patch 3 is separate: the FP-E50 stops voicing notes after the first
event of a packet that carries several, so each event is sent in its
own packet. It can be taken or left independently of patches 1-2.

Tested on a Roland FP-E50 (firmware 1.23) with an earlier version of
these changes on 5.72: discovery finds the BLE-MIDI I/O characteristic
and MIDI works both ways. unit/test-gatt and unit/test-midi pass on master.

Link: https://github.com/bluez/bluez/issues/604

Jarrah Bloomfield (3):
  shared/gatt-helpers: Handle mixed-length characteristic records
  unit/test-gatt: Add mixed-length characteristic discovery test
  midi: Send one MIDI event per packet

 profiles/midi/midi.c      |  10 +++
 src/shared/gatt-helpers.c | 130 +++++++++++++++++++++++++++++++++++++-
 unit/test-gatt.c          |  69 ++++++++++++++++++++
 3 files changed, 207 insertions(+), 2 deletions(-)

-- 
2.43.0

