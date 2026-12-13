Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797193770;
	b=Fet5u919H86S4XfVmIRd/HyaV+OjiWGxSBe6Ovdj8rZCNYxF+qMuk7ItT/1UXxoRLaMT
	 hlSylF15iP2kTmbVolmEYkAUq9wbzDXiDHCWO7S1ZUwoFMO88/Op/G9kSBfQUC3KVeHy5
	 YJ1t+H04dhvG35botpfRPE5sflUzTsa3jZVna9Yl96X6Bq7yhweeoFoWhNqfXs5LPVQ6I
	 rb7+MBtp9CdDG0BpYneaTN7tfW1Ty0Njb0k7o+AjvJXRPgsvQvwlvjWMnWVTBa1lLv0vH
	 /hnPtc00Yb1DzJMEz6F1UNoABoEAAL198o8PZaySViS8KcVRvSxsQzj89Okfh+vT9Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
	b=4c+ci7BbTClN4En2KHsoBRDI72AeTTo7WMPmPsyw7GvWpdH+TextdBCxfApdb+/8khrC
	 590hTMijupsMUQek9ncDe2dI0Rpzw8gXGJ0doMZaI9dgbt/y4NMBaaYv5eqpdvcrNaPBG
	 jVllMsrHV9MXt5i9IkRvRNCQCo0LZmn7K8WaK+TshAQE+sMpioTUZtlCww39fBi9LBkou
	 GLqPdx1zyFgSRQwhyrbXxKX0iyLxY3uU9EjXbcI6Ymz2soMb2rDJy3/DcvCBG6PvEm0Mf
	 4Jc5R8cxRIK0wZE23+74thkG02utr3BCEv0zdz01TMG/m+RryaMGAcmB/JM9rAGQjxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRVuw7B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8217606A327
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 20:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8217606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MfRVuw7B
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1416565241.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 12:29:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797193769; cv=none;
        d=google.com; s=arc-20260327;
        b=OgxeXpcPKKMk+zN4UbMch2j06IWUexO6PPqPkSTHUrm/4aJtUHOVu+DvwR8l+18pdw
         eZkKcAIuIWih67ovfYxA3WAtMaSywfszEUrdQQ2D6bdewZ3w20Zzrmw3irz4Ke5JA1o3
         1C6zv3YBbOSzbx7S3V9r4a7RK99PKXVkA3CSJBA3ngbHKAhPvnP8uZ6rw1Ybnkh57jRf
         IR7J0yz/Xsni5GnHl7nYxvxtrEOCeh+RLCKvfOTUwQOBPixTXXOfk1l1njv+xAqT3LpJ
         NwzVP1z+5rN1wdz9UERxvSLWQNz8d91yNA86gWjNfLtusEdcSvrUBZDiuqCT5kTWjiOG
         FJ0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        fh=oc9LUtNdsi2B9HNQBJyYuZvhmx8hhhZrum0tfxRr8aw=;
        b=otYhmjtXN9VWyoM4jdAhJPjHGnw8zRolaCFqeWEvqc97FjHtxobbEbXgJ0aBIcMptg
         P2dKXrF/5RpvpHVOH0w4Se29QNy0TQlnYDozqvtCl3J1HjL/+S3Zv6nT+/EGS9LweDlr
         R/kfZYGBpqm6BoBKtry12ptLVaAG3TcA0BzL2zlxfEKDb0ufNDKsQLzkFW0yQ/Od16Km
         1U9gwerjK1Od2dAtojZnB24ftNl0ZjVlAKgR1ocrk1SQSRt2TyJh/bIIB9v3XryxrmVK
         MgUzRrxW52RvtA1FcTmh+sJmLzzBvOpuWKjzAz+TJlMks9TldxDKY8kXD1LT1ib1cFFR
         CCQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193769; x=1797798569; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        b=MfRVuw7BXv3CKs7mOB0K2AbXIB23BFPX6zO3I4rrZDqfIoTCl8bTEHWf01QXDd8TM0
         AfbUVnYh8ydZO4oUPMCF0UHBEGRPL5O4JA/w4eifnqnL3kqfTLAe3X1NvSTr6pmnyxqe
         QwhC71X7vCvUddqmbz5I67kO9wZO5Vk6KGLh3ngVgc/Ug0m8hbL1fdOKCw90HTkubdbo
         fLMU0WMZI+gxhHDcer2I64NuLOMC/gpvipygxfHe0QElI7ELIcCYDMfa6v8WazPbn9NN
         OqZ/bwdS7V5D8frsSnav2bMX5/X8Ver+SBFjiLhiaKguxqw0TKHQAhZB50/RKhgPxlba
         gjKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193769; x=1797798569;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iNmhUgQVQJJTtygyxge6judxFbxNm/FRJHBCzOxDAqk=;
        b=HVnMHbdOI3yqCFZrKLNguoolKWtUDqB64NEWxZWEtCA23icmVkQiN0jFOsSfXt0OXz
         S6qpQDC0Q1/4eVh70IdzqGeIQyPlL9050bWPswcA1SsR0BlCwt0tqnGt5sDlkClQyBI7
         hdErQbPxyNhMcVU6hGWhVH7d2fwPgPS+Q6Ub48IqAF5MdHaoaFPPVmH/hYNmg4L47G8r
         BhGQLSmBRpYxR4vcL+HQk9P4wdkg7bMeHVptXRcTjmSxhet6ZJozglWHoXwDgqF1t7hx
         FN0cRW7DKqvplCmIjT8/YzS5tITHkTpAMKueAU5cfi3jahwiYCpCNA0sa1OQNhuTEEbf
         ymGg==
X-Gm-Message-State: AB4q+uGTz3/+hNsRkzulB5JJyEYDs/BCnIl0eER0HrfKTWfZ53LIQnct
	0TgyorZLwMXFh26Csw16+y6HIaL/rSl4zsuFYNuyjB4L+TJLvyTh6JoY9sRPgw++NSSXffHCU90
	45bJmMxfdowOXRMgcA7ng2SrVGzWPzWS883CP30k=
X-Gm-Gg: AZFdTZd30syzxeRPImMjorwZ8twK1xpiMK/vAFpUMZNkoBR6KuSCVMpdcq4tOtsth3g
	WNTIj2J/PclIeIeOvRlrR+hXU0WoBtuD1UDfPyP1IJpkiJ/Zeal//jl6mZyokKo4OGcNzL/HVl1
	YMPp1+bklSLMKz2o9ybQhMhuZESfpjEWrOhC95HXTHciyYACFZqc0Rigks8/PAYkIH9wevoP7+I
	k8T5AOeXmx0TAO4BC9gyp3KWBNiEkXkW+ThR85D6vQtl2o/KjWsT4t4I/+sKf9OnUwE/d6BZp6A
	tevMzNvlaKD3zOy4k/RS51rcXDll6ln5nCO4sDPfsgZnrbY2ywJVOlr9HWfc2cEDsL99yebqNv3
	TsvQIt8YmJ4ftC0Y7OImB/i8hr9Jw3X+KhJ1lhPNRfrgPQQz/fiTtPFiwfeajlzO22C3dncBLZx
	AwWvuiQr9CIC3l23tMaO9pwCz3ZX7vJGPgNUZt/a+f/kBPq111ZqJzkdNj6ikfLSZvZ95EXpD65
	Q==
X-Received: by 2002:a05:6102:3711:b0:7cb:bda3:27ab with SMTP id
 ada2fe7eead31-7db88c81c2fmr2949264137.13.1797193768665; Sun, 13 Dec 2026
 12:29:28 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: David <volcmen@gmail.com>
Date: Sun, 13 Dec 2026 22:29:17 +0200
X-Gm-Features: Aa3M54r-1GGqhV_MiMNCU9pfaMDWiSMSvkjsHu1B4QGLLQjELAPx9sd5JcedR8s
Message-ID: <CAP_gZfJbt9pjzGnhb+K8Le1osVpZ_hE9WgLabapRNGShMRQZGA@mail.gmail.com>
Subject: [PATCH] Bluetooth: btintel: Avoid completing an exception dump
 without payload
To: linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

btintel_diagnostics() starts a devcoredump before cloning the exception
event. If skb_clone() fails, hci_devcd_append() returns -ENOMEM. The
driver ignores that error and still calls hci_devcd_complete(). If the
completion allocation succeeds, the dump worker can mark a header-only
dump as complete.

Clone the event before starting a dump. Free the clone if initialization
fails. Once passed to hci_devcd_append(), the clone belongs to the dump
API even on failure. Request an abort if append or completion fails.
The abort is best effort since it can also fail under memory pressure.
Keep forwarding the original event to the Bluetooth stack.

Tested the driver functions in a guest with a synthetic Intel exception
event and the HCI queue workers paused. With clone failure injected,
the original driver queued INIT and COMPLETE without a payload. The
patched driver queued neither. Both forwarded the original event.
The success case queued INIT, payload and COMPLETE in both versions.

OpenAI Codex assisted with the analysis, implementation, guest test
and commit message.

Fixes: d5359a7f583a ("Bluetooth: btintel: Direct exception event to
bluetooth stack")
Signed-off-by: volcmen <volcmen@gmail.com>
---
Based on bluetooth.git b8897792d795. Built the original and modified
btintel modules against Arch Linux 7.3.7-zen1-1-zen headers. The guest
ran the same Zen kernel with its packaged Bluetooth core. A test module
compiled the relevant functions from both revisions, injected failures
at call sites and checked the real dump and receive queues. Initialization,
append and completion failure cases were also checked. The test stops
before dump processing. No physical controller fault was induced.

This came out of a separate investigation of AX210 disconnects.
There is no evidence that this error caused the disconnects.
 drivers/bluetooth/btintel.c | 39 +++++++++++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/bluetooth/btintel.c b/drivers/bluetooth/btintel.c
index 4cc5273..e43ce57 100644
--- a/drivers/bluetooth/btintel.c
+++ b/drivers/bluetooth/btintel.c
@@ -4162,9 +4162,36 @@ int btintel_configure_setup(struct hci_dev
*hdev, const char *driver_name)
 }
 EXPORT_SYMBOL_GPL(btintel_configure_setup);

+static int btintel_dump_exception(struct hci_dev *hdev, struct sk_buff *skb)
+{
+       struct sk_buff *clone;
+       int err;
+
+       /* Do not start a dump unless the exception payload is available. */
+       clone = skb_clone(skb, GFP_ATOMIC);
+       if (!clone)
+               return -ENOMEM;
+
+       err = hci_devcd_init(hdev, skb->len);
+       if (err) {
+               kfree_skb(clone);
+               return err;
+       }
+
+       /* hci_devcd_append() consumes the clone even on failure. */
+       err = hci_devcd_append(hdev, clone);
+       if (!err)
+               err = hci_devcd_complete(hdev);
+       if (err)
+               hci_devcd_abort(hdev);
+
+       return err;
+}
+
 static int btintel_diagnostics(struct hci_dev *hdev, struct sk_buff *skb)
 {
        struct intel_tlv *tlv = (void *)&skb->data[5];
+       int err;

        if (skb->len < 5 + sizeof(*tlv) + sizeof(tlv->val[0]))
                goto recv_frame;
@@ -4178,14 +4205,10 @@ static int btintel_diagnostics(struct hci_dev
*hdev, struct sk_buff *skb)
        case INTEL_TLV_FATAL_EXCEPTION:
        case INTEL_TLV_DEBUG_EXCEPTION:
        case INTEL_TLV_TEST_EXCEPTION:
-               /* Generate devcoredump from exception */
-               if (!hci_devcd_init(hdev, skb->len)) {
-                       hci_devcd_append(hdev, skb_clone(skb, GFP_ATOMIC));
-                       hci_devcd_complete(hdev);
-               } else {
-                       bt_dev_err(hdev, "Failed to generate devcoredump");
-               }
-       break;
+               err = btintel_dump_exception(hdev, skb);
+               if (err)
+                       bt_dev_err_ratelimited(hdev, "Intel exception
dump failed (%d)", err);
+               break;
        default:
                bt_dev_err(hdev, "Invalid exception type %02X", tlv->val[0]);
        }
