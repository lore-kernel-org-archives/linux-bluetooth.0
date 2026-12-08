Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735688;
	b=RIoSO8Mw2qXA2bRtGeAfPEH7+Xvn9AGKE2XoLszUg1XYvhgLFI3+txXAj4mCix3iqFTT
	 nnw5F3YF0kaTT8T5m643/Uts9WXkemsuRHgvxOCkhC957oUHdexh5TGfUt/srbzQppy0k
	 SfbOD8r0oLzgY7gDkAqXYcvV5jMO/q05vbOmjG01MsgFWzFFMNJIB8Z8+mOFIwveu6bYN
	 f/OFJfJJEToCK1VhnCwOkGdPFwP8WsfxZ238JLxfyG6gQfYNzN7Uvh5A8sj5h9A3g4QGX
	 qXsPCnyW1wFe/1DibGempcTvD6HuSCVLe9Gff6ePfd0mfyUavszCE+5wmeKKYCK9etg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eKys7pHwmpvqrpJy5pmDi355LbKMJUZtEbWICs40A1E=;
	b=v/J50A0dN0ZgYwHmJW9MlgCT90q2gsdWd5hCw3ha5LRAV3KWrGlEY3XzEw1eouvJUDR0
	 uG0Kv8++GO6eMWWGnqXqC+YKYwyc9t5hGT57PabEQAflqoaUP8UtFIHWae6DUpoNo/mGn
	 +QLla3O86Muqsoc2Yi6mKGIuwHuXlk7LdX6+dDG6+/zY33Uk19ELT5+2I9Gw2OWc0vtYZ
	 sJ20t5XiyxkU29i53RNZWLePQcTnaBKo00Oxyn+vVMa7T83MBr9iDvgq2x+iek4jAtB6z
	 4LypCgDnOmyvD9uoExczso0nVdQQ1Ry/eDpt1F6ag6kVJXQYSCb2QfqGvoCube2pycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2BzK7j8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE2A6606A335
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE2A6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A2BzK7j8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so4026885e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735685; x=1797340485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eKys7pHwmpvqrpJy5pmDi355LbKMJUZtEbWICs40A1E=;
        b=A2BzK7j8uJIuLIvKDGRdC+g/k/CccpYnIHLClac1CeN09IVU6uiSP3qCJZm9U6dDkL
         q4LvP/BPCGUV77Vymr7oEJc+jbDM3YJHYjnmGOm9KbQ1kv1SV8IOxqbewa3sxBwNuM0h
         Xf+GkqRFKsc2h9CbAesni4kBhLoTr45HSXMjfvDHCNROh62zoCaoipKG+rsx0kKKXXb1
         esIQj8kJa7H6p6ve4x/fa9p5p88vJX32vQ3Dwrvn25WvMwMSCLZ0+xx3eOVnbrEBcUcD
         Y0xkl+RaKQe3bdznbMTaxLHNe4kF8NGBgPhNpL5if+AyJqF338u2vUHvz9w/MDuthvh7
         Bkmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735685; x=1797340485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eKys7pHwmpvqrpJy5pmDi355LbKMJUZtEbWICs40A1E=;
        b=JwErZ+O3OMuBLB1EA0dwhBrhHVO/gZg5Hl1EvRao9a1W5FiV4UHqs2eSRyyNZFxXL0
         beABSVViJaJIDBAugVuLuOYUznz+IbBOdp1P/Ei9WaizNVdp1SY2kb4plE6unJuW0o0m
         1/PMWLIqI8GlRmWBehxuoVvcAtA6ZKZO7rOKfw3i3UlGgvB/vRkQQpfrGgA72d5AVsQP
         vNimvKOV+SDF5zVwPrOzGdnfnKO+FWuwtTOcpARNNN176nkiyaOO5dNSfWAyl7swWP3O
         IwScEzpSfDqBokMcI1NFQixFI7cuGZoLvtmlxbE4BfCws85O+AZDgtBgHdWux75UPpxq
         Hz3w==
X-Gm-Message-State: APuU4Z9GnTyxsd/GtW6SiJSjo3unCIGcgAeWrzrYjW+rFj+O93f5w6HE
	HgaW6U2345dm+wcfTwxVCAvwHaL2eoZy+6Jk8Az5fno8bGqKlvA18ATHOnKtlmA6
X-Gm-Gg: AZFdTZd/C60aCQNYC1h15rMzclrLxUHe/FlKvnpToUJddJCajTKhmYXp3T2TMlopWfp
	XvKXdhSHAj5JgvlMHyE4MoIlggtODivttiuu7PXTPXKpUyMr9z8qOh6i2+j93FOWrMBjhSskHUH
	tLw88YRY1PM9T/9OtD/aJ6RSWxMQhLMEgVTSPKRBIxKzzwlCUGuj5ced45wzzpuwB/LcbW2AkYE
	K7s4n3k1O8MSCaiunokpC1bzo+2JELdrSzhIdv5fXVY4EXVKDEnu3QRApfVSo76mW5E5Tqso0sk
	pVIAEGhweCH/Wc453ulrTlWdql+glwcVu1Nrs0pLD/6YzjdwfSk8zjsAjoy3j4JEyMdWBWdOL/J
	NxnUJFlO73I4zfJmwAYNtpMBARNiz+cG8MxnAj1+25Dqq2uvEGSRS7ca7U7jaFj6ZELfh5ftZLg
	XvGMJEavygc3mptqxd1/RQbmeDuXU/Za2OdgPaDhsV8V9pAzSvbJSQjQaGMKyrTQ96nob7BoDy5
	LbCE6InJIiulmADtgA2lrECppmrUS9EqsJt8YEl0kMSwgRh9vT6YA7DCeHE742vbaw/g2cj7kgx
	l4qXppDWmgMF9v7gothGtaqRK692NJaOGK+k9P8jsST8hg9bc6s05Ito4pDGynYFZuPN4Ww=
X-Received: by 2002:a05:600c:1512:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bbf10aa40bmr139618755e9.2.1796735684330;
        Tue, 08 Dec 2026 05:14:44 -0800 (PST)
Received: from schinder.fritz.box ([2001:9e8:b3bd:7300:723c:1eeb:d8a5:a057])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07c03ab9sm89663575e9.2.2026.12.08.05.14.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:14:43 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v5 13/13] mgmt-tester: Add periodic advertising and PAwR tests
Date: Tue,  8 Dec 2026 14:14:21 +0100
Message-ID: <20261208131421.363040-14-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208131421.363040-1-rolandschober1968@gmail.com>
References: <20261208131421.363040-1-rolandschober1968@gmail.com>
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

Add tests for Add Periodic Advertising Parameters, Add Periodic
Advertising Data, Set Periodic Advertising Subevent Data and the
Periodic Advertising Subevent Data Request event:

 - the HCI commands sent for plain periodic advertising and for
   Periodic Advertising with Responses, on a second instance as well,
   which gets an advertising SID of its own;
 - Add Extended Advertising Data, which enables the advertising set
   and then its train, also after one which was refused;
 - parameters and states which are refused, Add Extended Advertising
   Parameters for a periodic instance, and controllers without the
   features;
 - an instance which waits for its data: it is not advertised by Set
   Advertising off or on resume, a command for another instance does
   not end its wait, and commands queued behind its parameters do not
   replace it;
 - Remove Advertising, Set Powered off and Set Low Energy off with a
   train running, where periodic advertising has to be disabled before
   the advertising set is removed, and the first two after a command
   for the instance was refused;
 - an instance with a timeout and a train: when the advertising of the
   set ends, the instance stays, the data requests go on, Add Extended
   Advertising Data starts the advertising again and Remove
   Advertising ends the train; Set Advertising and Set Connectable do
   not advertise it meanwhile, and powering off removes it;
 - Set Advertising on a controller with one advertising set, which is
   Busy while a periodic instance uses the set;
 - suspend with a train: the two events are masked, and the data
   requests come again after resume;
 - subevent data sent before the controller asked for it, in answer to
   its request, in two commands at once and twice for one subevent;
 - subevent data the kernel refuses: a subevent or a response slot the
   train does not have, a subevent named twice and more entries than
   the HCI command takes.

Assisted-by: Claude:claude-fable-5-2
---
 tools/mgmt-tester.c | 3703 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 3226 insertions(+), 477 deletions(-)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index acf40b8a2..94446931e 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -37,6 +37,7 @@
 #include "emulator/btdev.h"
 
 #include "src/shared/util.h"
+#include "src/shared/io.h"
 #include "src/shared/tester.h"
 #include "src/shared/mgmt.h"
 #include "src/shared/queue.h"
@@ -8228,6 +8229,1772 @@ static void setup_command_generic(const void *test_data)
 	}
 }
 
+/* Periodic advertising and Periodic Advertising with Responses over MGMT */
+static const uint8_t pa_ext_adv_params[] = {
+	0x01, /* instance */
+	0x80, 0x00, 0x00, 0x00, /* flags: secondary channel LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_2[] = {
+	0x02, /* instance */
+	0x80, 0x00, 0x00, 0x00, /* flags: secondary channel LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_conn[] = {
+	0x01, /* instance */
+	0x81, 0x00, 0x00, 0x00, /* flags: connectable, LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_params_legacy[] = {
+	0x01, /* instance */
+	0x00, 0x00, 0x00, 0x00, /* flags: none, legacy PDUs */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_data[] = {
+	0x01, /* instance */
+	0x04, /* Ad data len */
+	0x00, /* Scan response data len */
+	0x03, /* Section length */
+	0x19, /* GAP Appearance */
+	0x01,
+	0x23,
+};
+
+static const uint8_t pa_ext_adv_data_2[] = {
+	0x02, /* instance */
+	0x04, /* Ad data len */
+	0x00, /* Scan response data len */
+	0x03, /* Section length */
+	0x19, /* GAP Appearance */
+	0x01,
+	0x23,
+};
+
+static const uint8_t pa_instance_1[] = { 0x01 };
+static const uint8_t pa_instance_2[] = { 0x02 };
+static const uint8_t pa_instance_all[] = { 0x00 };
+
+static const uint8_t pa_params[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, /* num_subevents */
+	0x00, /* subevent_interval */
+	0x00, /* response_slot_delay */
+	0x00, /* response_slot_spacing */
+	0x00, /* num_response_slots */
+};
+
+static const uint8_t pa_params_2[] = {
+	0x02, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+static const uint8_t pa_params_short[] = {
+	0x01, /* instance */
+	0x05, 0x00, /* min_interval: below 7.5 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+static const uint8_t pa_params_min_max[] = {
+	0x01, /* instance */
+	0x51, 0x00, /* min_interval: above the maximum */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+};
+
+/* An interval which leaves time to answer a data request, also on a slow
+ * machine: the controller asks again with every interval.
+ */
+static const uint8_t pawr_params[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+/* The first data request comes after one interval: time to send data which
+ * was not asked for
+ */
+static const uint8_t pawr_params_slow[] = {
+	0x01, /* instance */
+	0x40, 0x06, /* min_interval: 2 s */
+	0x40, 0x06, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+/* The interval has room for the subevents: only their number is wrong */
+static const uint8_t pawr_params_subevents[] = {
+	0x01, /* instance */
+	0x00, 0x04, /* min_interval: 1.28 s */
+	0x00, 0x04, /* max_interval */
+	0x81, /* num_subevents: more than 128 */
+	0x06, 0x02, 0x08, 0x05,
+};
+
+/* The command may be longer: fields can be added to it later */
+static const uint8_t pa_params_long[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x00, /* not known to the kernel */
+};
+
+static const uint8_t pa_params_pawr_values[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x00, /* num_subevents: none */
+	0x06, /* subevent_interval */
+	0x00, 0x00, 0x00,
+};
+
+static const uint8_t pawr_params_subevent_interval[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x05, /* subevent_interval: below 7.5 ms */
+	0x02, 0x08, 0x05,
+};
+
+static const uint8_t pawr_params_subevents_interval[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x41, /* subevent_interval: five of them take 406.25 ms */
+	0x02, 0x08, 0x05,
+};
+
+static const uint8_t pawr_params_slot_delay[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x00, /* response_slot_delay: none */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t pawr_params_slots[] = {
+	0x01, /* instance */
+	0x40, 0x01, /* min_interval: 400 ms */
+	0x40, 0x01, /* max_interval */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x09, /* response_slot_spacing: five slots take 5.625 ms */
+	0x05, /* num_response_slots */
+};
+
+/* More subevents than one Set PA Subevent Data command can have entries */
+static const uint8_t pawr_params_16[] = {
+	0x01, /* instance */
+	0x40, 0x06, /* min_interval: 2 s */
+	0x40, 0x06, /* max_interval */
+	0x10, /* num_subevents */
+	0x06, /* subevent_interval: 7.5 ms */
+	0x02, /* response_slot_delay: 2.5 ms */
+	0x08, /* response_slot_spacing: 1 ms */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t pa_ext_adv_params_scan[] = {
+	0x01, /* instance */
+	0x80, 0x00, 0x01, 0x00, /* flags: LE 1M, scannable */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t pa_ext_adv_data_scan_rsp[] = {
+	0x01, /* instance */
+	0x04, /* Ad data len */
+	0x04, /* Scan response data len */
+	0x03, 0x19, 0x01, 0x23, /* GAP Appearance */
+	0x03, 0x19, 0x01, 0x23,
+};
+
+static const uint8_t pa_add_advertising[] = {
+	0x01, /* instance */
+	0x00, 0x00, 0x00, 0x00, /* flags */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, /* adv data len */
+	0x00, /* scan rsp len */
+};
+
+static const uint8_t hci_pa_params[] = {
+	0x01, /* handle */
+	0x50, 0x00, /* min_interval */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, /* properties */
+};
+
+static const uint8_t hci_pa_params_2[] = {
+	0x02, /* handle */
+	0x50, 0x00, /* min_interval */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, /* properties */
+};
+
+static const uint8_t hci_pa_params_v2[] = {
+	0x01, /* handle */
+	0x40, 0x01, /* min_interval */
+	0x40, 0x01, /* max_interval */
+	0x00, 0x00, /* properties */
+	0x05, /* num_subevents */
+	0x06, /* subevent_interval */
+	0x02, /* response_slot_delay */
+	0x08, /* response_slot_spacing */
+	0x05, /* num_response_slots */
+};
+
+static const uint8_t hci_pa_enable[] = { 0x01, 0x01 };
+static const uint8_t hci_pa_disable[] = { 0x00, 0x01 };
+static const uint8_t hci_pa_remove_set[] = { 0x01 };
+
+static const uint8_t pa_data[] = {
+	0x01, /* instance */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00, /* Manufacturer data */
+};
+
+static const uint8_t pa_data_len[] = {
+	0x01, /* instance */
+	0x05, /* data_len: one more than there is */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t hci_pa_data[] = {
+	0x01, /* handle */
+	0x03, /* operation: complete */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_0[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_1[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x01, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x01,
+};
+
+static const uint8_t pa_subevent_data_5[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x05, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x05,
+};
+
+static const uint8_t pa_subevent_data_slots[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x01, /* response_slot_start */
+	0x05, /* response_slot_count: one beyond the last slot */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_same[] = {
+	0x01, /* instance */
+	0x02, /* num_subevents */
+	0x00, 0x00, 0x05, /* subevent 0 */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+	0x00, 0x00, 0x05, /* subevent 0 again */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x01,
+};
+
+/* One entry more than the HCI command can have. Without data, as the
+ * command has no room for 16 entries with data either.
+ */
+static const uint8_t pa_subevent_data_16[] = {
+	0x01, /* instance */
+	0x10, /* num_subevents */
+	0x00, 0x00, 0x05, 0x00,
+	0x01, 0x00, 0x05, 0x00,
+	0x02, 0x00, 0x05, 0x00,
+	0x03, 0x00, 0x05, 0x00,
+	0x04, 0x00, 0x05, 0x00,
+	0x05, 0x00, 0x05, 0x00,
+	0x06, 0x00, 0x05, 0x00,
+	0x07, 0x00, 0x05, 0x00,
+	0x08, 0x00, 0x05, 0x00,
+	0x09, 0x00, 0x05, 0x00,
+	0x0a, 0x00, 0x05, 0x00,
+	0x0b, 0x00, 0x05, 0x00,
+	0x0c, 0x00, 0x05, 0x00,
+	0x0d, 0x00, 0x05, 0x00,
+	0x0e, 0x00, 0x05, 0x00,
+	0x0f, 0x00, 0x05, 0x00,
+};
+
+static const uint8_t hci_pa_subevent_data_0[] = {
+	0x01, /* handle */
+	0x01, /* num_subevents */
+	0x00, /* subevent */
+	0x00, /* response_slot_start */
+	0x05, /* response_slot_count */
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_none[] = {
+	0x01, /* instance */
+	0x00, /* num_subevents */
+};
+
+static const uint8_t pa_subevent_data_short[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, 0x00, 0x05,
+	0x05, /* data_len: one more than there is */
+	0x03, 0xff, 0x59, 0x00,
+};
+
+static const uint8_t pa_subevent_data_long[] = {
+	0x01, /* instance */
+	0x01, /* num_subevents */
+	0x00, 0x00, 0x05,
+	0x04, /* data_len */
+	0x03, 0xff, 0x59, 0x00,
+	0x00, /* an octet after the last entry */
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_conn[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_conn,
+		.send_len = sizeof(pa_ext_adv_params_conn),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_legacy[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_legacy,
+		.send_len = sizeof(pa_ext_adv_params_legacy),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instances[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_periodic[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_train[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+/* Instance 1 advertises, instance 2 has the periodic advertising train */
+static const struct setup_mgmt_cmd pa_setup_trains[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params_2,
+		.send_len = sizeof(pa_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data_2,
+		.send_len = sizeof(pa_ext_adv_data_2),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_periodic[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train_slow[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params_slow,
+		.send_len = sizeof(pawr_params_slow),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train_16[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params_16,
+		.send_len = sizeof(pawr_params_16),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+/* Instance 1 advertises and has no train */
+static const struct setup_mgmt_cmd pa_setup_advertising[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static const struct setup_mgmt_cmd pa_setup_instance_scan[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_scan,
+		.send_len = sizeof(pa_ext_adv_params_scan),
+	},
+};
+
+/* The extended advertising parameters are set again for a periodic instance.
+ * The second instance gets an advertising SID of its own.
+ */
+static const uint8_t hci_pa_ext_adv_params[] = {
+	0x01, /* handle */
+	0x00, 0x00, /* properties: not connectable, not scannable */
+	0x00, 0x08, 0x00, /* min_interval */
+	0x00, 0x08, 0x00, /* max_interval */
+	0x07, /* channel_map */
+	0x00, /* own_addr_type */
+	0x00, /* peer_addr_type */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* peer_addr */
+	0x00, /* filter_policy */
+	0x00, /* tx_power: what the controller selected before */
+	0x01, /* primary_phy */
+	0x00, /* secondary_max_skip */
+	0x01, /* secondary_phy */
+	0x00, /* sid */
+	0x00, /* notif_enable */
+};
+
+static const uint8_t hci_pa_ext_adv_params_2[] = {
+	0x02, /* handle */
+	0x00, 0x00, /* properties: not connectable, not scannable */
+	0x00, 0x08, 0x00, /* min_interval */
+	0x00, 0x08, 0x00, /* max_interval */
+	0x07, /* channel_map */
+	0x00, /* own_addr_type */
+	0x00, /* peer_addr_type */
+	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, /* peer_addr */
+	0x00, /* filter_policy */
+	0x00, /* tx_power: what the controller selected before */
+	0x01, /* primary_phy */
+	0x00, /* secondary_max_skip */
+	0x01, /* secondary_phy */
+	0x01, /* sid: instance 1 has 0 */
+	0x00, /* notif_enable */
+};
+
+/* The train is not enabled yet: Add Extended Advertising Data does that */
+static const struct hci_cmd_data pa_params_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params),
+		.param = hci_pa_ext_adv_params,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS,
+		.len = sizeof(hci_pa_params),
+		.param = hci_pa_params,
+	},
+	{},
+};
+
+static const struct hci_cmd_data pa_params_2_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params_2),
+		.param = hci_pa_ext_adv_params_2,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS,
+		.len = sizeof(hci_pa_params_2),
+		.param = hci_pa_params_2,
+	},
+	{},
+};
+
+static const struct hci_cmd_data pawr_params_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+		.len = sizeof(hci_pa_ext_adv_params),
+		.param = hci_pa_ext_adv_params,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_PARAMS_V2,
+		.len = sizeof(hci_pa_params_v2),
+		.param = hci_pa_params_v2,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_ext_adv_enable[] = {
+	0x01, /* enable */
+	0x01, /* num_of_sets */
+	0x01, /* handle */
+	0x00, 0x00, /* duration */
+	0x00, /* max_events */
+};
+
+/* Add Extended Advertising Data enables the set and its train */
+static const struct hci_cmd_data pa_start_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+		.len = sizeof(hci_pa_ext_adv_enable),
+		.param = hci_pa_ext_adv_enable,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_enable),
+		.param = hci_pa_enable,
+	},
+	{},
+};
+
+/* Both commands have to be sent. Their order is not checked here: the
+ * emulator refuses to remove a set with periodic advertising enabled, which
+ * fails the command.
+ */
+static const struct hci_cmd_data pa_remove_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable),
+		.param = hci_pa_disable,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_REMOVE_ADV_SET,
+		.len = sizeof(hci_pa_remove_set),
+		.param = hci_pa_remove_set,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_disable_0[] = { 0x00, 0x00 };
+static const uint8_t hci_pa_remove_set_0[] = { 0x00 };
+
+/* The same for instance 1 of a controller with a single advertising set */
+static const struct hci_cmd_data pa_remove_1_set_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable_0),
+		.param = hci_pa_disable_0,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_REMOVE_ADV_SET,
+		.len = sizeof(hci_pa_remove_set_0),
+		.param = hci_pa_remove_set_0,
+	},
+	{},
+};
+
+static const uint8_t hci_pa_disable_2[] = { 0x00, 0x02 };
+
+static const struct hci_cmd_data pa_remove_all_hci_cmds[] = {
+	{
+		.opcode = BT_HCI_CMD_LE_SET_PA_ENABLE,
+		.len = sizeof(hci_pa_disable_2),
+		.param = hci_pa_disable_2,
+	},
+	{
+		.opcode = BT_HCI_CMD_LE_CLEAR_ADV_SETS,
+		.len = 0,
+	},
+	{},
+};
+
+static const struct generic_data pa_params_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_params_hci_cmds,
+};
+
+static const struct generic_data pa_params_success_2 = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instances,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instances),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_2,
+	.send_len = sizeof(pa_params_2),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_2,
+	.expect_len = sizeof(pa_instance_2),
+	.expect_hci_list = pa_params_2_hci_cmds,
+};
+
+static const struct generic_data pa_params_not_powered = {
+	.setup_settings = settings_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_REJECTED,
+};
+
+static const struct generic_data pa_params_no_instance = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_connectable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_conn,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_conn),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_legacy = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_legacy,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_legacy),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_short_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_short,
+	.send_len = sizeof(pa_params_short),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_min_above_max = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_min_max,
+	.send_len = sizeof(pa_params_min_max),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* For a controller without the feature, with or without an instance */
+static const struct generic_data pa_params_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pawr_params_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pawr_params_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pawr_params_hci_cmds,
+};
+
+static const struct generic_data pawr_params_too_many_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevents,
+	.send_len = sizeof(pawr_params_subevents),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_long_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_long,
+	.send_len = sizeof(pa_params_long),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_params_hci_cmds,
+};
+
+/* The parameters can be changed until the instance is advertised: here a
+ * train without subevents becomes one with subevents.
+ */
+static const struct generic_data pa_params_again = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pawr_params_hci_cmds,
+};
+
+static const struct generic_data pa_params_scannable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance_scan,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance_scan),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_params_advertising = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_advertising,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_advertising),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_params_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params,
+	.send_len = sizeof(pa_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_params_pawr_values_no_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_pawr_values,
+	.send_len = sizeof(pa_params_pawr_values),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_short_subevent_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevent_interval,
+	.send_len = sizeof(pawr_params_subevent_interval),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_subevents_beyond_interval = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_subevents_interval,
+	.send_len = sizeof(pawr_params_subevents_interval),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_no_slot_delay = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_slot_delay,
+	.send_len = sizeof(pawr_params_slot_delay),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pawr_params_slots_beyond_subevent = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params_slots,
+	.send_len = sizeof(pawr_params_slots),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* Add Extended Advertising Data starts the advertising and then the train */
+static const struct generic_data pa_start_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_start_hci_cmds,
+};
+
+/* A periodic instance is not scannable */
+static const struct generic_data pa_start_scan_rsp = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data_scan_rsp,
+	.send_len = sizeof(pa_ext_adv_data_scan_rsp),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* A periodic instance cannot be set up again: it has to be removed first */
+static const struct generic_data pa_ext_adv_params_periodic = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+	.send_param = pa_ext_adv_params,
+	.send_len = sizeof(pa_ext_adv_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_ext_adv_params_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+	.send_param = pa_ext_adv_params,
+	.send_len = sizeof(pa_ext_adv_params),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+static const struct generic_data pa_add_advertising_train_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_ADVERTISING,
+	.send_param = pa_add_advertising,
+	.send_len = sizeof(pa_add_advertising),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* For a controller without the feature, with or without an instance */
+static const struct generic_data pa_data_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pa_data_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_DATA,
+	.expect_hci_param = hci_pa_data,
+	.expect_hci_len = sizeof(hci_pa_data),
+};
+
+/* The data can be changed while the train runs */
+static const struct generic_data pa_data_success_running = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_DATA,
+	.expect_hci_param = hci_pa_data,
+	.expect_hci_len = sizeof(hci_pa_data),
+};
+
+static const struct generic_data pa_data_not_periodic = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_data_invalid_len = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data_len,
+	.send_len = sizeof(pa_data_len),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const uint8_t pa_data_structure[] = {
+	0x01, /* instance */
+	0x04, /* data_len */
+	0x04, 0xff, 0x59, 0x00, /* one octet more than there is */
+};
+
+static const struct generic_data pa_data_invalid_structure = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data_structure,
+	.send_len = sizeof(pa_data_structure),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_data_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_DATA,
+	.send_param = pa_data,
+	.send_len = sizeof(pa_data),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_remove_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+/* Global advertising cannot take the set of a periodic instance: the
+ * controller refuses legacy advertising on a set with a train.
+ */
+static const struct generic_data pawr_1_set_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_on_param,
+	.send_len = sizeof(set_adv_on_param),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* The same before the train is started */
+static const struct generic_data pawr_1_set_pending_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_periodic),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_on_param,
+	.send_len = sizeof(set_adv_on_param),
+	.expect_status = MGMT_STATUS_BUSY,
+};
+
+/* The instance and its train are still there: both can be removed */
+static const struct generic_data pa_1_set_queued_adv_on = {
+	.setup_adv_sets = 1,
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_1_set_hci_cmds,
+};
+
+static const struct generic_data pawr_remove_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+/* Instance 1 with a timeout of 1 s and a PAwR train */
+static const uint8_t pa_ext_adv_params_timeout[] = {
+	0x01, /* instance */
+	0x80, 0x20, 0x00, 0x00, /* flags: secondary channel LE 1M, timeout */
+	0x00, 0x00, /* duration */
+	0x01, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const struct setup_mgmt_cmd pawr_setup_train_timeout[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_timeout,
+		.send_len = sizeof(pa_ext_adv_params_timeout),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+/* The controller goes on with the train when the advertising of the set
+ * ends, and the kernel keeps the instance: Remove Advertising ends the train.
+ */
+static const struct generic_data pawr_timeout_remove = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+static const uint8_t hci_pa_ext_adv_enable_timeout[] = {
+	0x01, /* enable */
+	0x01, /* num_of_sets */
+	0x01, /* handle */
+	0x64, 0x00, /* duration: 1 s */
+	0x00, /* max_events */
+};
+
+/* Add Extended Advertising Data starts the advertising again */
+static const struct generic_data pawr_timeout_restart = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+	.expect_hci_param = hci_pa_ext_adv_enable_timeout,
+	.expect_hci_len = sizeof(hci_pa_ext_adv_enable_timeout),
+};
+
+/* An instance whose advertising has timed out keeps its train: nothing which
+ * enables advertising again by itself may set up or enable its set, and
+ * handle 0x00 stays off without Set Advertising.
+ */
+static const struct generic_data pawr_expired_adv_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_off_param,
+	.send_len = sizeof(set_adv_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_settings_unset = MGMT_SETTING_ADVERTISING,
+};
+
+static const struct generic_data pawr_expired_connectable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.send_opcode = MGMT_OP_SET_CONNECTABLE,
+	.send_param = set_connectable_on_param,
+	.send_len = sizeof(set_connectable_on_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_settings_set = MGMT_SETTING_CONNECTABLE,
+};
+
+/* What follows the known parameters has to be 0 */
+static const uint8_t pa_params_long_set[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00,
+	0x00, 0x01, /* not known to the kernel */
+};
+
+static const struct generic_data pa_params_long_set_invalid = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pa_params_long_set,
+	.send_len = sizeof(pa_params_long_set),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* A periodic instance which waits for its data is not advertised when Set
+ * Advertising is switched off.
+ */
+static const struct generic_data pa_pending_adv_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_SET_ADVERTISING,
+	.send_param = set_adv_off_param,
+	.send_len = sizeof(set_adv_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_settings_unset = MGMT_SETTING_ADVERTISING,
+};
+
+/* Instance 1 advertises, instance 2 is periodic and waits for its data */
+static const struct setup_mgmt_cmd pa_setup_adv_and_pending[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_2,
+		.send_len = sizeof(pa_ext_adv_params_2),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params_2,
+		.send_len = sizeof(pa_params_2),
+	},
+};
+
+static const struct generic_data pa_pending_resume = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_adv_and_pending,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_adv_and_pending),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_2,
+	.send_len = sizeof(pa_instance_2),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_2,
+	.expect_len = sizeof(pa_instance_2),
+};
+
+/* The instance and its train are still there: both can be removed */
+static const struct generic_data pa_queued_params = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_instance,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_instance),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+static const struct generic_data pa_remove_all_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_trains,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_trains),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_all,
+	.send_len = sizeof(pa_instance_all),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_all,
+	.expect_len = sizeof(pa_instance_all),
+	.expect_hci_list = pa_remove_all_hci_cmds,
+};
+
+/* The emulator refuses LE Clear Advertising Sets while periodic advertising
+ * is enabled, which fails Set Powered. The instance goes with the advertising
+ * sets, as any instance does.
+ */
+static const struct generic_data pawr_power_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_POWERED,
+	.send_param = set_powered_off_param,
+	.send_len = sizeof(set_powered_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+};
+
+/* Add Extended Advertising Data was refused before, and the periodic instance
+ * has no train yet: nothing of it may stand in the way of LE Clear
+ * Advertising Sets.
+ */
+static const struct generic_data pa_refused_power_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_SET_POWERED,
+	.send_param = set_powered_off_param,
+	.send_len = sizeof(set_powered_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+};
+
+/* A periodic instance is kept when Add Extended Advertising Data is refused,
+ * and can be started with the next one.
+ */
+static const struct generic_data pa_refused_start = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic),
+	.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+	.send_param = pa_ext_adv_data,
+	.send_len = sizeof(pa_ext_adv_data),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_start_hci_cmds,
+};
+
+static const char pa_settings_le_off[] = { 0x81, 0x00, 0x00, 0x00 };
+
+/* Set Low Energy off forgets the instances: the train has to be disabled
+ * before that, or no later power off can clear the advertising sets.
+ */
+static const struct generic_data pa_le_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_SET_LE,
+	.send_param = set_le_off_param,
+	.send_len = sizeof(set_le_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_settings_le_off,
+	.expect_len = sizeof(pa_settings_le_off),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_ENABLE,
+	.expect_hci_param = hci_pa_disable,
+	.expect_hci_len = sizeof(hci_pa_disable),
+};
+
+/* An instance with a running train is kept when the command is refused */
+static const struct generic_data pa_refused_remove = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_REMOVE_ADVERTISING,
+	.send_param = pa_instance_1,
+	.send_len = sizeof(pa_instance_1),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+	.expect_hci_list = pa_remove_hci_cmds,
+};
+
+static const struct generic_data pa_subevent_data_no_subevents = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_not_supported = {
+	.setup_settings = settings_powered_le,
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_NOT_SUPPORTED,
+};
+
+static const struct generic_data pa_subevent_data_not_powered = {
+	.setup_settings = settings_le,
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_REJECTED,
+};
+
+static const struct generic_data pa_subevent_data_no_entries = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_none,
+	.send_len = sizeof(pa_subevent_data_none),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_short_entry = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_short,
+	.send_len = sizeof(pa_subevent_data_short),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_trailing = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_long,
+	.send_len = sizeof(pa_subevent_data_long),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has subevents 0 to 4 */
+static const struct generic_data pa_subevent_data_no_such_subevent = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_5,
+	.send_len = sizeof(pa_subevent_data_5),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has response slots 0 to 4 */
+static const struct generic_data pa_subevent_data_no_such_slot = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_slots,
+	.send_len = sizeof(pa_subevent_data_slots),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+static const struct generic_data pa_subevent_data_subevent_twice = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_same,
+	.send_len = sizeof(pa_subevent_data_same),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The train has 16 subevents, the HCI command takes 15 entries */
+static const struct generic_data pa_subevent_data_too_many = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_16,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_16),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_16,
+	.send_len = sizeof(pa_subevent_data_16),
+	.expect_status = MGMT_STATUS_INVALID_PARAMS,
+};
+
+/* The controller refuses data it has not asked for yet */
+static const struct generic_data pa_subevent_data_no_request = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_slow,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_slow),
+	.send_opcode = MGMT_OP_SET_PA_SUBEVENT_DATA,
+	.send_param = pa_subevent_data_0,
+	.send_len = sizeof(pa_subevent_data_0),
+	.expect_status = MGMT_STATUS_BUSY,
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA,
+	.expect_hci_param = hci_pa_subevent_data_0,
+	.expect_hci_len = sizeof(hci_pa_subevent_data_0),
+};
+
+/* What a test sends when the controller asks for subevent data, and the
+ * status it expects for each command.
+ */
+struct pawr_answer {
+	const void *param;
+	uint16_t len;
+	uint8_t status;
+};
+
+static const uint8_t pawr_data_request_all[] = {
+	0x01, /* instance */
+	0x00, /* subevent_start */
+	0x05, /* subevent_data_count */
+};
+
+static const struct pawr_answer pawr_answers_one[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* Both commands are out before the controller answers the first */
+static const struct pawr_answer pawr_answers_two[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ pa_subevent_data_1, sizeof(pa_subevent_data_1),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* The controller takes the data of a subevent once */
+static const struct pawr_answer pawr_answers_twice[] = {
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_BUSY },
+	{ pa_subevent_data_1, sizeof(pa_subevent_data_1),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+/* The train has subevents 0 to 4. The kernel refuses the first command
+ * and the second one still gets through.
+ */
+static const struct pawr_answer pawr_answers_refused[] = {
+	{ pa_subevent_data_5, sizeof(pa_subevent_data_5),
+						MGMT_STATUS_INVALID_PARAMS },
+	{ pa_subevent_data_0, sizeof(pa_subevent_data_0),
+						MGMT_STATUS_SUCCESS },
+	{ }
+};
+
+static const struct generic_data pawr_data_request = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+};
+
+static const struct generic_data pawr_answer_success = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA,
+	.expect_hci_param = hci_pa_subevent_data_0,
+	.expect_hci_len = sizeof(hci_pa_subevent_data_0),
+	.send_param = pawr_answers_one,
+};
+
+static const struct generic_data pawr_answer_two = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_param = pawr_answers_two,
+};
+
+/* The second answer has to be out before the controller asks again: the
+ * slow train leaves 2 s for it
+ */
+static const struct generic_data pawr_answer_twice = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_slow,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_slow),
+	.send_param = pawr_answers_twice,
+};
+
+static const struct generic_data pawr_answer_refused = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.send_param = pawr_answers_refused,
+};
+
+/* The data requests go on when the advertising of the set has ended */
+static const struct generic_data pawr_timeout_answer = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.expect_hci_command = BT_HCI_CMD_LE_SET_PA_SUBEVENT_DATA,
+	.expect_hci_param = hci_pa_subevent_data_0,
+	.expect_hci_len = sizeof(hci_pa_subevent_data_0),
+	.send_param = pawr_answers_one,
+};
+
+static void pawr_answer_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct pawr_answer *answer = user_data;
+
+	tester_print("Set PA Subevent Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
+
+	if (status != answer->status) {
+		tester_warn("Expected status 0x%02x", answer->status);
+		tester_test_failed();
+		return;
+	}
+
+	if (status == MGMT_STATUS_SUCCESS &&
+			(length != sizeof(pa_instance_1) ||
+			memcmp(param, pa_instance_1, length))) {
+		tester_warn("Unexpected return parameters");
+		tester_test_failed();
+		return;
+	}
+
+	test_condition_complete(data);
+}
+
+static void pawr_data_request_callback(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+	const struct pawr_answer *answer = test->send_param;
+
+	/* Only the first request of the train is answered */
+	if (!data->mgmt_alt_ev_id)
+		return;
+
+	mgmt_unregister(data->mgmt_alt, data->mgmt_alt_ev_id);
+	data->mgmt_alt_ev_id = 0;
+
+	if (length != sizeof(pawr_data_request_all) ||
+			memcmp(param, pawr_data_request_all, length)) {
+		tester_warn("Unexpected data request:");
+		util_hexdump('>', param, length, print_debug, "");
+		tester_test_failed();
+		return;
+	}
+
+	for (; answer && answer->param; answer++) {
+		test_add_condition(data);
+
+		/* Not mgmt_send(), which waits for the reply to the first
+		 * command before it sends the second.
+		 */
+		mgmt_send_nowait(data->mgmt, MGMT_OP_SET_PA_SUBEVENT_DATA,
+					data->mgmt_index, answer->len,
+					answer->param, pawr_answer_callback,
+					(void *) answer, NULL);
+	}
+
+	test_condition_complete(data);
+}
+
+/* Wait for the first data request of the train and answer it */
+static void test_pawr_answer(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+
+	if (test->expect_hci_command) {
+		hciemu_add_central_post_command_hook(data->hciemu,
+						command_hci_callback, data);
+		test_add_condition(data);
+	}
+
+	data->mgmt_alt_ev_id = mgmt_register(data->mgmt_alt,
+					MGMT_EV_PA_SUBEVENT_DATA_REQUEST,
+					data->mgmt_index,
+					pawr_data_request_callback,
+					NULL, NULL);
+	test_add_condition(data);
+}
+
 static const uint8_t add_advertising_param_empty[] = {
 	0x01,			/* adv instance */
 	0x00, 0x00, 0x00, 0x00,	/* flags: none */
@@ -11877,32 +13644,260 @@ static void setup_ll_privacy_set_flags_1(const void *test_data)
 					sizeof(add_device_le_public_param_1),
 					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
-}
+}
+
+static void setup_set_device_flags_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_setup_failed();
+		return;
+	}
+
+	tester_print("Device Flags are set");
+
+	test_setup_condition_complete(tester_get_data());
+}
+
+static void setup_ll_privacy_add_2(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	unsigned char param[] = { 0x01 };
+
+	data->setup_settle = true;
+
+	/* Add IRKs of Device1 and Device2 */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_2_devices_param),
+					load_irks_2_devices_param,
+					setup_load_irks_callback, NULL, NULL);
+
+	/* Set Powered On */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_condition_callback,
+					NULL, NULL);
+
+	/* Add Device 1 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_1),
+					add_device_le_public_param_1,
+					setup_add_device_callback, NULL, NULL);
+	/* Device 1 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_1),
+					set_device_flags_param_1,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+}
+
+static void setup_ll_privacy_set_flags_3(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	unsigned char param[] = { 0x01 };
+
+	data->setup_settle = true;
+
+	/* Add IRKs of Device1 and Device2 */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_2_devices_param),
+					load_irks_2_devices_param,
+					setup_load_irks_callback, NULL, NULL);
+
+	/* Set Powered On */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_condition_callback,
+					NULL, NULL);
+
+	/* Add Device 1 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_1),
+					add_device_le_public_param_1,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 1 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_1),
+					set_device_flags_param_1,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	/* Add Device 2 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_2),
+					add_device_le_public_param_2,
+					setup_add_device_callback, NULL, NULL);
+}
+
+static const uint8_t set_device_flags_param_3[] = {
+	0x33, 0x33, 0x33, 0x44, 0x55, 0x66,	/* BDADDR */
+	0x01,					/* Type - LE Public */
+	0x06, 0x00, 0x00, 0x00			/* Flags -
+						 * Device Privacy
+						 * Address Resolution
+						 */
+};
+
+static void setup_ll_privacy_3_devices(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	unsigned char param[] = { 0x01 };
+
+	data->setup_settle = true;
+
+	/* Add IRKs of 4 Devices */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_4_devices_param),
+					load_irks_4_devices_param,
+					setup_load_irks_callback, NULL, NULL);
+
+	/* Add Device 1 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_1),
+					add_device_le_public_param_1,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 1 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_1),
+					set_device_flags_param_1,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	/* Add Device 2 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_2),
+					add_device_le_public_param_2,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 2 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_2),
+					set_device_flags_param_2,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	/* Add Device 3 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_3),
+					add_device_le_public_param_3,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 3 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_3),
+					set_device_flags_param_3,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_condition_callback,
+					NULL, NULL);
+}
+
+static void setup_ll_privacy_set_flags_4(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	unsigned char param[] = { 0x01 };
+
+	data->setup_settle = true;
+
+	hciemu_set_central_le_rl_len(data->hciemu, 4);
+
+	/* Add IRKs of 4 Devices */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_4_devices_param),
+					load_irks_4_devices_param,
+					setup_load_irks_callback, NULL, NULL);
+
+	/* Add Device 1 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_1),
+					add_device_le_public_param_1,
+					setup_add_device_callback, NULL, NULL);
 
-static void setup_set_device_flags_callback(uint8_t status, uint16_t length,
-					const void *param, void *user_data)
-{
-	if (status != MGMT_STATUS_SUCCESS) {
-		tester_setup_failed();
-		return;
-	}
+	/* Device 1 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_1),
+					set_device_flags_param_1,
+					setup_set_device_flags_callback, NULL,
+					NULL);
 
-	tester_print("Device Flags are set");
+	/* Add Device 2 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_2),
+					add_device_le_public_param_2,
+					setup_add_device_callback, NULL, NULL);
 
-	test_setup_condition_complete(tester_get_data());
+	/* Device 2 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_2),
+					set_device_flags_param_2,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	/* Add Device 3 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_3),
+					add_device_le_public_param_3,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 3 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_3),
+					set_device_flags_param_3,
+					setup_set_device_flags_callback, NULL,
+					NULL);
+
+	/* Add Device 4 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_4),
+					add_device_le_public_param_4,
+					setup_add_device_callback, NULL, NULL);
+
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_condition_callback,
+					NULL, NULL);
 }
 
-static void setup_ll_privacy_add_2(const void *test_data)
+static void setup_ll_privacy_add_3(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
 	unsigned char param[] = { 0x01 };
 
 	data->setup_settle = true;
 
-	/* Add IRKs of Device1 and Device2 */
+	hciemu_set_central_le_al_len(data->hciemu, 2);
+
+	/* Add IRKs of 3 Devices */
 	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_2_devices_param),
-					load_irks_2_devices_param,
+					sizeof(load_irks_3_devices_param),
+					load_irks_3_devices_param,
 					setup_load_irks_callback, NULL, NULL);
 
 	/* Set Powered On */
@@ -11918,6 +13913,7 @@ static void setup_ll_privacy_add_2(const void *test_data)
 					sizeof(add_device_le_public_param_1),
 					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
+
 	/* Device 1 Flags */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
@@ -11925,87 +13921,159 @@ static void setup_ll_privacy_add_2(const void *test_data)
 					set_device_flags_param_1,
 					setup_set_device_flags_callback, NULL,
 					NULL);
+
+	/* Add Device 2 */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
+					sizeof(add_device_le_public_param_2),
+					add_device_le_public_param_2,
+					setup_add_device_callback, NULL, NULL);
+
+	/* Device 2 Flags */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
+					sizeof(set_device_flags_param_2),
+					set_device_flags_param_2,
+					setup_set_device_flags_callback, NULL,
+					NULL);
 }
 
-static void setup_ll_privacy_set_flags_3(const void *test_data)
+/* Enable LL Privacy and Add 2 devices */
+static void setup_ll_privacy_device2_discovry(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
 	unsigned char param[] = { 0x01 };
+	uint8_t disc_param[] = { 0x06 };
 
 	data->setup_settle = true;
 
-	/* Add IRKs of Device1 and Device2 */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_2_devices_param),
-					load_irks_2_devices_param,
-					setup_load_irks_callback, NULL, NULL);
-
-	/* Set Powered On */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
 					sizeof(param), param,
 					setup_powered_condition_callback,
 					NULL, NULL);
+	/* Load IRKs */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_2_devices_param),
+					load_irks_2_devices_param,
+					setup_load_irks_callback, NULL, NULL);
 
-	/* Add Device 1 */
+	/* Load Device1 */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
 					sizeof(add_device_le_public_param_1),
 					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
 
-	/* Device 1 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_1),
-					set_device_flags_param_1,
-					setup_set_device_flags_callback, NULL,
-					NULL);
-
-	/* Add Device 2 */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
 					sizeof(add_device_le_public_param_2),
 					add_device_le_public_param_2,
 					setup_add_device_callback, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_START_DISCOVERY, data->mgmt_index,
+					sizeof(disc_param), disc_param,
+					setup_discovery_callback, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_STOP_DISCOVERY, data->mgmt_index,
+					sizeof(disc_param), disc_param,
+					setup_discovery_callback, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_REMOVE_DEVICE, data->mgmt_index,
+					sizeof(add_device_rsp_le_public),
+					add_device_rsp_le_public,
+					setup_remove_device_callback,
+					NULL, NULL);
 }
 
-static const uint8_t set_device_flags_param_3[] = {
-	0x33, 0x33, 0x33, 0x44, 0x55, 0x66,	/* BDADDR */
-	0x01,					/* Type - LE Public */
-	0x06, 0x00, 0x00, 0x00			/* Flags -
-						 * Device Privacy
-						 * Address Resolution
-						 */
-};
+/* Enable LL Privacy and Add Advertising */
+static void setup_ll_privacy_add_4(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
+	unsigned char param[] = { 0x01 };
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
 
-static void setup_ll_privacy_3_devices(const void *test_data)
+	data->setup_settle = true;
+
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+					sizeof(adv_param), adv_param,
+					setup_add_adv_callback, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_callback, NULL, NULL);
+}
+
+/* Enable LL Privacy and Add Advertising */
+static void setup_ll_privacy_set_flags_5(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
 	unsigned char param[] = { 0x01 };
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
 
 	data->setup_settle = true;
 
-	/* Add IRKs of 4 Devices */
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	/* Add IRKs of Device1 */
 	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_4_devices_param),
-					load_irks_4_devices_param,
+					sizeof(load_irks_le_public_param_1),
+					load_irks_le_public_param_1,
 					setup_load_irks_callback, NULL, NULL);
 
+	/* Set Powered On */
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					NULL, NULL, NULL);
+
+	/* Add Advertising Instance */
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+					sizeof(adv_param), adv_param,
+					setup_add_adv_callback_adv, NULL, NULL);
+
 	/* Add Device 1 */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
 					sizeof(add_device_le_public_param_1),
 					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
+}
 
-	/* Device 1 Flags */
+static void setup_ll_privacy_set_flags_6(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
+	unsigned char param[] = { 0x01 };
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
+
+	data->setup_settle = true;
+
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	/* Add IRKs of Device1 and Device2 */
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_2_devices_param),
+					load_irks_2_devices_param,
+					setup_load_irks_callback, NULL, NULL);
+
+	/* Set Powered On */
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					NULL, NULL, NULL);
+
+	/* Add Advertising Instance 1 */
 	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_1),
-					set_device_flags_param_1,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+					sizeof(adv_param), adv_param,
+					setup_add_adv_callback_adv, NULL, NULL);
 
 	/* Add Device 2 */
 	test_add_setup_condition(data);
@@ -12022,36 +14090,29 @@ static void setup_ll_privacy_3_devices(const void *test_data)
 					setup_set_device_flags_callback, NULL,
 					NULL);
 
-	/* Add Device 3 */
+	/* Add Device 1 */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_3),
-					add_device_le_public_param_3,
+					sizeof(add_device_le_public_param_1),
+					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
-
-	/* Device 3 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_3),
-					set_device_flags_param_3,
-					setup_set_device_flags_callback, NULL,
-					NULL);
-
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_condition_callback,
-					NULL, NULL);
 }
 
-static void setup_ll_privacy_set_flags_4(const void *test_data)
+static void setup_ll_privacy_adv_3_devices(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
 	unsigned char param[] = { 0x01 };
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
 
 	data->setup_settle = true;
 
-	hciemu_set_central_le_rl_len(data->hciemu, 4);
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+					sizeof(adv_param), adv_param,
+					setup_add_adv_callback, NULL, NULL);
 
 	/* Add IRKs of 4 Devices */
 	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
@@ -12104,13 +14165,6 @@ static void setup_ll_privacy_set_flags_4(const void *test_data)
 					setup_set_device_flags_callback, NULL,
 					NULL);
 
-	/* Add Device 4 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_4),
-					add_device_le_public_param_4,
-					setup_add_device_callback, NULL, NULL);
-
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
 					sizeof(param), param,
@@ -12118,27 +14172,27 @@ static void setup_ll_privacy_set_flags_4(const void *test_data)
 					NULL, NULL);
 }
 
-static void setup_ll_privacy_add_3(const void *test_data)
+static void setup_ll_privacy_adv_1_device_2_advs(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
 	unsigned char param[] = { 0x01 };
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
 
 	data->setup_settle = true;
 
-	hciemu_set_central_le_al_len(data->hciemu, 2);
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
 
-	/* Add IRKs of 3 Devices */
+	/* Add IRKs of 4 Devices */
 	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_3_devices_param),
-					load_irks_3_devices_param,
+					sizeof(load_irks_4_devices_param),
+					load_irks_4_devices_param,
 					setup_load_irks_callback, NULL, NULL);
 
-	/* Set Powered On */
-	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
 					sizeof(param), param,
-					setup_powered_condition_callback,
-					NULL, NULL);
+					NULL, NULL, NULL);
 
 	/* Add Device 1 */
 	test_add_setup_condition(data);
@@ -12169,544 +14223,756 @@ static void setup_ll_privacy_add_3(const void *test_data)
 					set_device_flags_param_2,
 					setup_set_device_flags_callback, NULL,
 					NULL);
+
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+					sizeof(adv_param), adv_param,
+					setup_add_adv_callback_adv, NULL, NULL);
 }
 
-/* Enable LL Privacy and Add 2 devices */
-static void setup_ll_privacy_device2_discovry(const void *test_data)
+static void setup_add_2_advertisings(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
+	unsigned char param[] = { 0x01 };
+
+	tester_print("Adding advertising instance while powered");
+
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
+						sizeof(param), &param,
+						NULL, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					NULL, NULL, NULL);
+
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+						sizeof(adv_param), adv_param,
+						setup_add_adv_callback_adv,
+						NULL, NULL);
+}
+
+static void setup_add_2_advertisings_no_power(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	struct mgmt_cp_add_advertising *cp;
+	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
+	unsigned char param[] = { 0x01 };
+
+	tester_print("Adding advertising instance while not powered");
+
+	cp = (struct mgmt_cp_add_advertising *) adv_param;
+	setup_add_adv_param(cp, 1);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
+						sizeof(param), &param,
+						NULL, NULL, NULL);
+
+	test_add_setup_condition(data);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
+						sizeof(adv_param), adv_param,
+						setup_add_adv_callback_adv,
+						NULL, NULL);
+}
+
+static void setup_ll_privacy_enable_powered(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	unsigned char param[] = { 0x01 };
+	struct bthost *bthost;
+
+	data->setup_settle = true;
+
+	bthost = hciemu_client_get_host(data->hciemu);
+	bthost_set_scan_params(bthost, 0x01, 0x00, 0x00);
+	bthost_set_scan_enable(bthost, 0x01);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_callback, NULL, NULL);
+}
+
+static void setup_ll_privacy_add_adv(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+	unsigned char param[] = { 0x01 };
+	unsigned char set_adv_param[] = { 0x02 };
+	struct bthost *bthost;
+
+	data->setup_settle = true;
+
+	/* Setup bthost to enable the scan */
+	bthost = hciemu_client_get_host(data->hciemu);
+	bthost_set_scan_params(bthost, 0x01, 0x00, 0x00);
+	bthost_set_scan_enable(bthost, 0x01);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_CONNECTABLE, data->mgmt_index,
+						sizeof(param), &param,
+						NULL, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_BONDABLE, data->mgmt_index,
+						sizeof(param), &param,
+						NULL, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_IO_CAPABILITY, data->mgmt_index,
+					sizeof(test->io_cap), &test->io_cap,
+					NULL, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+						sizeof(set_adv_param),
+						&set_adv_param,
+						NULL, NULL, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+					sizeof(param), param,
+					setup_powered_callback, NULL, NULL);
+}
+
+static void setup_ll_privacy_add_device(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
 	unsigned char param[] = { 0x01 };
-	uint8_t disc_param[] = { 0x06 };
 
 	data->setup_settle = true;
 
+	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
+					sizeof(load_irks_le_public_param_1),
+					load_irks_le_public_param_1,
+					setup_load_irks_callback, NULL, NULL);
+
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
 					sizeof(param), param,
 					setup_powered_condition_callback,
 					NULL, NULL);
-	/* Load IRKs */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_2_devices_param),
-					load_irks_2_devices_param,
-					setup_load_irks_callback, NULL, NULL);
 
-	/* Load Device1 */
 	test_add_setup_condition(data);
 	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
 					sizeof(add_device_le_public_param_1),
 					add_device_le_public_param_1,
 					setup_add_device_callback, NULL, NULL);
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_2),
-					add_device_le_public_param_2,
-					setup_add_device_callback, NULL, NULL);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_START_DISCOVERY, data->mgmt_index,
-					sizeof(disc_param), disc_param,
-					setup_discovery_callback, NULL, NULL);
+static bool power_off(uint16_t index)
+{
+	int sk, err;
+
+	sk = hci_open_dev(index);
+	if (sk < 0)
+		return false;
+
+	err = ioctl(sk, HCIDEVDOWN, index);
+
+	hci_close_dev(sk);
+
+	if (err < 0)
+		return false;
+
+	return true;
+}
+
+/* Read HCI commands in the expect_hci_list and add it to the queue
+ */
+static void add_expect_hci_list(struct test_data *data)
+{
+	const struct generic_data *test = data->test_data;
+	const struct hci_cmd_data *hci_cmd_data;
+
+	/* Initialize the queue */
+	data->expect_hci_q = queue_new();
+
+	hci_cmd_data = test->expect_hci_list;
+	for (; hci_cmd_data->opcode; hci_cmd_data++) {
+		struct hci_entry *entry;
+
+		entry = new0(struct hci_entry, 1);
+		entry->cmd_data = hci_cmd_data;
+		queue_push_tail(data->expect_hci_q, entry);
+
+		test_add_condition(data);
+	}
+}
+
+static void test_command_generic(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct generic_data *test = data->test_data;
+	const void *send_param = test->send_param;
+	uint16_t send_len = test->send_len;
+	unsigned int id;
+	uint16_t index;
+
+	index = test->send_index_none ? MGMT_INDEX_NONE : data->mgmt_index;
+
+	if (test->expect_settings_set || test->expect_settings_unset ||
+					test->expect_settings_spontaneous) {
+		tester_print("Registering new settings notification");
+
+		id = mgmt_register(data->mgmt, MGMT_EV_NEW_SETTINGS, index,
+				command_generic_new_settings, NULL, NULL);
+		data->mgmt_settings_id = id;
+
+		id = mgmt_register(data->mgmt_alt, MGMT_EV_NEW_SETTINGS, index,
+				command_generic_new_settings_alt, NULL, NULL);
+		data->mgmt_alt_settings_id = id;
+		test_add_condition(data);
+
+		if (test->expect_settings_spontaneous)
+			test_add_condition(data);
+	}
+
+	if (test->expect_alt_ev) {
+		tester_print("Registering %s notification",
+					mgmt_evstr(test->expect_alt_ev));
+		id = mgmt_register(data->mgmt_alt, test->expect_alt_ev, index,
+					command_generic_event_alt, NULL, NULL);
+		data->mgmt_alt_ev_id = id;
+		test_add_condition(data);
+	}
+
+	if (test->expect_hci_command) {
+		tester_print("Registering HCI command callback");
+		hciemu_add_central_post_command_hook(data->hciemu,
+						command_hci_callback, data);
+		test_add_condition(data);
+	} else if (test->expect_hci_list) {
+		/* Use this when it needs to check more than 1 hci command.
+		 * However, it cannot be used with expect_hci_command.
+		 */
+		tester_print("Registering HCI command list callback");
+		hciemu_add_central_post_command_hook(data->hciemu,
+					command_hci_list_callback, data);
+		add_expect_hci_list(data);
+	}
+
+	if (test->send_opcode == 0x0000) {
+		tester_print("Executing no-op test");
+		return;
+	}
+
+	tester_print("Sending %s (0x%04x)", mgmt_opstr(test->send_opcode),
+							test->send_opcode);
+
+	if (test->send_func)
+		send_param = test->send_func(&send_len);
+
+	if (test->force_power_off) {
+		mgmt_send_nowait(data->mgmt, test->send_opcode, index,
+					send_len, send_param,
+					command_generic_callback, NULL, NULL);
+		power_off(data->mgmt_index);
+	} else {
+		mgmt_send(data->mgmt, test->send_opcode, index, send_len,
+					send_param, command_generic_callback,
+					NULL, NULL);
+	}
 
-	mgmt_send(data->mgmt, MGMT_OP_STOP_DISCOVERY, data->mgmt_index,
-					sizeof(disc_param), disc_param,
-					setup_discovery_callback, NULL, NULL);
+	test_add_condition(data);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_REMOVE_DEVICE, data->mgmt_index,
-					sizeof(add_device_rsp_le_public),
-					add_device_rsp_le_public,
-					setup_remove_device_callback,
-					NULL, NULL);
+static void pa_timeout_removed(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_warn("Advertising Removed although the train goes on");
+	tester_test_failed();
 }
 
-/* Enable LL Privacy and Add Advertising */
-static void setup_ll_privacy_add_4(const void *test_data)
+static void pa_timeout_expired(void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char param[] = { 0x01 };
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-
-	data->setup_settle = true;
+	const struct generic_data *test = data->test_data;
 
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
+	mgmt_unregister(data->mgmt_alt, data->mgmt_alt_ev_id);
+	data->mgmt_alt_ev_id = 0;
 
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-					sizeof(adv_param), adv_param,
-					setup_add_adv_callback, NULL, NULL);
+	if (test->send_opcode)
+		test_command_generic(test);
+	else
+		test_pawr_answer(test);
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_callback, NULL, NULL);
+	test_condition_complete(data);
 }
 
-/* Enable LL Privacy and Add Advertising */
-static void setup_ll_privacy_set_flags_5(const void *test_data)
+/* Let the advertising of the instance time out, which may not remove the
+ * instance, and go on with the test then.
+ */
+static void test_pa_after_timeout(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char param[] = { 0x01 };
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-
-	data->setup_settle = true;
-
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
 
-	/* Add IRKs of Device1 */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_le_public_param_1),
-					load_irks_le_public_param_1,
-					setup_load_irks_callback, NULL, NULL);
-
-	/* Set Powered On */
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					NULL, NULL, NULL);
-
-	/* Add Advertising Instance */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-					sizeof(adv_param), adv_param,
-					setup_add_adv_callback_adv, NULL, NULL);
+	data->mgmt_alt_ev_id = mgmt_register(data->mgmt_alt,
+					MGMT_EV_ADVERTISING_REMOVED,
+					data->mgmt_index, pa_timeout_removed,
+					NULL, NULL);
+	test_add_condition(data);
 
-	/* Add Device 1 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_1),
-					add_device_le_public_param_1,
-					setup_add_device_callback, NULL, NULL);
+	tester_wait(2, pa_timeout_expired, NULL);
 }
 
-static void setup_ll_privacy_set_flags_6(const void *test_data)
+static void pa_refused_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char param[] = { 0x01 };
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-
-	data->setup_settle = true;
-
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
-
-	/* Add IRKs of Device1 and Device2 */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_2_devices_param),
-					load_irks_2_devices_param,
-					setup_load_irks_callback, NULL, NULL);
-
-	/* Set Powered On */
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					NULL, NULL, NULL);
-
-	/* Add Advertising Instance 1 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-					sizeof(adv_param), adv_param,
-					setup_add_adv_callback_adv, NULL, NULL);
 
-	/* Add Device 2 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_2),
-					add_device_le_public_param_2,
-					setup_add_device_callback, NULL, NULL);
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
 
-	/* Device 2 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_2),
-					set_device_flags_param_2,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	if (status != MGMT_STATUS_INVALID_PARAMS) {
+		tester_warn("Expected status 0x%02x",
+					MGMT_STATUS_INVALID_PARAMS);
+		tester_test_failed();
+		return;
+	}
 
-	/* Add Device 1 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_1),
-					add_device_le_public_param_1,
-					setup_add_device_callback, NULL, NULL);
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
 }
 
-static void setup_ll_privacy_adv_3_devices(const void *test_data)
+/* Send Add Extended Advertising Data with scan response data, which the
+ * kernel refuses for a periodic instance, before the command of the test.
+ */
+static void test_pa_refused_data(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char param[] = { 0x01 };
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-
-	data->setup_settle = true;
 
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA, data->mgmt_index,
+				sizeof(pa_ext_adv_data_scan_rsp),
+				pa_ext_adv_data_scan_rsp,
+				pa_refused_data_callback, NULL, NULL);
+	test_add_condition(data);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-					sizeof(adv_param), adv_param,
-					setup_add_adv_callback, NULL, NULL);
+/* The set of an instance which is not to be advertised (its advertising has
+ * timed out, or it still waits for its data) is left alone, and without Set
+ * Advertising handle 0x00 is not enabled. The user data is the handle of the
+ * instance, with PA_QUIET_GLOBAL if handle 0x00 may be enabled.
+ */
+#define PA_QUIET_GLOBAL	0x100
 
-	/* Add IRKs of 4 Devices */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_4_devices_param),
-					load_irks_4_devices_param,
-					setup_load_irks_callback, NULL, NULL);
+static bool pa_quiet_params_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_params *cp = data;
+	uint8_t handle = PTR_TO_UINT(user_data);
 
-	/* Add Device 1 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_1),
-					add_device_le_public_param_1,
-					setup_add_device_callback, NULL, NULL);
+	if (len >= sizeof(*cp) && cp->handle == handle) {
+		tester_warn("Parameters set for handle 0x%02x", handle);
+		tester_test_failed();
+	}
 
-	/* Device 1 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_1),
-					set_device_flags_param_1,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	return true;
+}
 
-	/* Add Device 2 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_2),
-					add_device_le_public_param_2,
-					setup_add_device_callback, NULL, NULL);
+static bool pa_quiet_enable_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_enable *cp = data;
+	const struct bt_hci_cmd_ext_adv_set *set = data + sizeof(*cp);
+	unsigned int quiet = PTR_TO_UINT(user_data);
+	uint8_t handle = quiet;
 
-	/* Device 2 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_2),
-					set_device_flags_param_2,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	if (len < sizeof(*cp) + sizeof(*set) || !cp->enable)
+		return true;
 
-	/* Add Device 3 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_3),
-					add_device_le_public_param_3,
-					setup_add_device_callback, NULL, NULL);
+	if (set->handle == handle) {
+		tester_warn("Handle 0x%02x enabled", handle);
+		tester_test_failed();
+	} else if (!set->handle && !(quiet & PA_QUIET_GLOBAL)) {
+		tester_warn("Handle 0x00 enabled without Set Advertising");
+		tester_test_failed();
+	}
 
-	/* Device 3 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_3),
-					set_device_flags_param_3,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	return true;
+}
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_condition_callback,
-					NULL, NULL);
+static void pa_quiet_add_hooks(struct test_data *data, unsigned int quiet)
+{
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+					pa_quiet_params_hook,
+					UINT_TO_PTR(quiet));
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+					pa_quiet_enable_hook,
+					UINT_TO_PTR(quiet));
 }
 
-static void setup_ll_privacy_adv_1_device_2_advs(const void *test_data)
+static void pa_expired_adv_on_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char param[] = { 0x01 };
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-
-	data->setup_settle = true;
-
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
-
-	/* Add IRKs of 4 Devices */
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_4_devices_param),
-					load_irks_4_devices_param,
-					setup_load_irks_callback, NULL, NULL);
-
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					NULL, NULL, NULL);
 
-	/* Add Device 1 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_1),
-					add_device_le_public_param_1,
-					setup_add_device_callback, NULL, NULL);
+	tester_print("Set Advertising on: %s (0x%02x)", mgmt_errstr(status),
+								status);
 
-	/* Device 1 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_1),
-					set_device_flags_param_1,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
 
-	/* Add Device 2 */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_2),
-					add_device_le_public_param_2,
-					setup_add_device_callback, NULL, NULL);
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
+}
 
-	/* Device 2 Flags */
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_DEVICE_FLAGS, data->mgmt_index,
-					sizeof(set_device_flags_param_2),
-					set_device_flags_param_2,
-					setup_set_device_flags_callback, NULL,
-					NULL);
+/* Set Advertising on, then the command of the test (Set Advertising off):
+ * the kernel advertises the instances again then.
+ */
+static void pa_expired_adv_toggle(struct test_data *data)
+{
+	pa_quiet_add_hooks(data, 0x01 | PA_QUIET_GLOBAL);
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-					sizeof(adv_param), adv_param,
-					setup_add_adv_callback_adv, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+				sizeof(set_adv_on_param), set_adv_on_param,
+				pa_expired_adv_on_callback, NULL, NULL);
+	test_add_condition(data);
 }
 
-static void setup_add_2_advertisings(const void *test_data)
+static void pa_expired_adv_toggle_start(void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-	unsigned char param[] = { 0x01 };
 
-	tester_print("Adding advertising instance while powered");
+	pa_expired_adv_toggle(data);
+	test_condition_complete(data);
+}
 
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
+static void test_pa_expired_adv_toggle(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
-						sizeof(param), &param,
-						NULL, NULL, NULL);
+	test_add_condition(data);
+	tester_wait(2, pa_expired_adv_toggle_start, NULL);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					NULL, NULL, NULL);
+static void pa_expired_command_start(void *user_data)
+{
+	struct test_data *data = tester_get_data();
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-						sizeof(adv_param), adv_param,
-						setup_add_adv_callback_adv,
-						NULL, NULL);
+	pa_quiet_add_hooks(data, 0x01);
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
 }
 
-static void setup_add_2_advertisings_no_power(const void *test_data)
+static void test_pa_expired_command(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
-	struct mgmt_cp_add_advertising *cp;
-	unsigned char adv_param[sizeof(*cp) + TESTER_ADD_ADV_DATA_LEN];
-	unsigned char param[] = { 0x01 };
 
-	tester_print("Adding advertising instance while not powered");
+	test_add_condition(data);
+	tester_wait(2, pa_expired_command_start, NULL);
+}
 
-	cp = (struct mgmt_cp_add_advertising *) adv_param;
-	setup_add_adv_param(cp, 1);
+static bool pa_expired_drop_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_enable *cp = data;
+	const struct bt_hci_cmd_ext_adv_set *set = data + sizeof(*cp);
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_LE, data->mgmt_index,
-						sizeof(param), &param,
-						NULL, NULL, NULL);
+	if (len < sizeof(*cp) + sizeof(*set) || !cp->enable ||
+							set->handle != 0x01)
+		return true;
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_ADVERTISING, data->mgmt_index,
-						sizeof(adv_param), adv_param,
-						setup_add_adv_callback_adv,
-						NULL, NULL);
+	tester_print("Dropping LE Set Extended Advertising Enable");
+
+	return false;
 }
 
-static void setup_ll_privacy_enable_powered(const void *test_data)
+static void pa_expired_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	unsigned char param[] = { 0x01 };
-	struct bthost *bthost;
 
-	data->setup_settle = true;
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+					mgmt_errstr(status), status);
 
-	bthost = hciemu_client_get_host(data->hciemu);
-	bthost_set_scan_params(bthost, 0x01, 0x00, 0x00);
-	bthost_set_scan_enable(bthost, 0x01);
+	/* The kernel reports a command the controller did not answer as
+	 * Authentication Failed.
+	 */
+	if (status != MGMT_STATUS_AUTH_FAILED) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_AUTH_FAILED);
+		tester_test_failed();
+		return;
+	}
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_callback, NULL, NULL);
+	hciemu_del_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE);
+
+	pa_expired_adv_toggle(data);
+	test_condition_complete(data);
 }
 
-static void setup_ll_privacy_add_adv(const void *test_data)
+static void pa_expired_data_start(void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	const struct generic_data *test = data->test_data;
-	unsigned char param[] = { 0x01 };
-	unsigned char set_adv_param[] = { 0x02 };
-	struct bthost *bthost;
 
-	data->setup_settle = true;
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+					pa_expired_drop_hook, NULL);
 
-	/* Setup bthost to enable the scan */
-	bthost = hciemu_client_get_host(data->hciemu);
-	bthost_set_scan_params(bthost, 0x01, 0x00, 0x00);
-	bthost_set_scan_enable(bthost, 0x01);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA, data->mgmt_index,
+				sizeof(pa_ext_adv_data), pa_ext_adv_data,
+				pa_expired_data_callback, NULL, NULL);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_CONNECTABLE, data->mgmt_index,
-						sizeof(param), &param,
-						NULL, NULL, NULL);
+/* Add Extended Advertising Data for the expired instance fails, as the
+ * controller does not answer the enabling: the instance stays expired.
+ */
+static void test_pa_expired_data_fails(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_BONDABLE, data->mgmt_index,
-						sizeof(param), &param,
-						NULL, NULL, NULL);
+	test_add_condition(data);
+	tester_wait(2, pa_expired_data_start, NULL);
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_IO_CAPABILITY, data->mgmt_index,
-					sizeof(test->io_cap), &test->io_cap,
-					NULL, NULL, NULL);
+/* The same for an instance which waits for its data: no timeout to wait for */
+static void test_pa_pending_adv_toggle(const void *test_data)
+{
+	pa_expired_adv_toggle(tester_get_data());
+}
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
-						sizeof(set_adv_param),
-						&set_adv_param,
-						NULL, NULL, NULL);
+static bool pa_force_suspend(struct test_data *data, bool enable)
+{
+	struct vhci *vhci = hciemu_get_vhci(data->hciemu);
 
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_callback, NULL, NULL);
+	tester_print("%s via force_suspend", enable ? "Suspend" : "Resume");
+
+	if (vhci_set_force_suspend(vhci, enable)) {
+		tester_warn("Unable to set force_suspend");
+		tester_test_failed();
+		return false;
+	}
+
+	return true;
 }
 
-static void setup_ll_privacy_add_device(const void *test_data)
+/* The command of the test while advertising is paused */
+static void test_pa_paused_command(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
-	unsigned char param[] = { 0x01 };
 
-	data->setup_settle = true;
+	if (!pa_force_suspend(data, true))
+		return;
 
-	mgmt_send(data->mgmt, MGMT_OP_LOAD_IRKS, data->mgmt_index,
-					sizeof(load_irks_le_public_param_1),
-					load_irks_le_public_param_1,
-					setup_load_irks_callback, NULL, NULL);
+	test_command_generic(test_data);
+}
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
-					sizeof(param), param,
-					setup_powered_condition_callback,
-					NULL, NULL);
+/* Pause and resume advertising: instance 2, which waits for its data, is not
+ * advertised then.
+ */
+static void test_pa_pending_resume(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
 
-	test_add_setup_condition(data);
-	mgmt_send(data->mgmt, MGMT_OP_ADD_DEVICE, data->mgmt_index,
-					sizeof(add_device_le_public_param_1),
-					add_device_le_public_param_1,
-					setup_add_device_callback, NULL, NULL);
+	pa_quiet_add_hooks(data, 0x02);
+
+	if (!pa_force_suspend(data, true) || !pa_force_suspend(data, false))
+		return;
 
+	test_command_generic(test_data);
 }
 
-static bool power_off(uint16_t index)
+static bool pa_queue_hold_hook(const void *data, uint16_t len,
+							void *user_data)
 {
-	int sk, err;
+	const struct bt_hci_cmd_le_set_ext_adv_params *cp = data;
 
-	sk = hci_open_dev(index);
-	if (sk < 0)
-		return false;
+	if (len < sizeof(*cp) || cp->handle != 0x02)
+		return true;
 
-	err = ioctl(sk, HCIDEVDOWN, index);
+	tester_print("Dropping LE Set Extended Advertising Parameters");
 
-	hci_close_dev(sk);
+	return false;
+}
 
-	if (err < 0)
-		return false;
+static void pa_queued_params_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
 
-	return true;
+	tester_print("Add Extended Advertising Parameters: %s (0x%02x)",
+					mgmt_errstr(status), status);
+
+	if (status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_BUSY);
+		tester_test_failed();
+		return;
+	}
+
+	test_command_generic(data->test_data);
+	test_condition_complete(data);
 }
 
-/* Read HCI commands in the expect_hci_list and add it to the queue
+/* Queue Add Extended Advertising Parameters for instance 1 behind the commands
+ * which make it periodic and start its train: it is checked again when its
+ * turn has come, and the instance and its train stay. The queue is held by a
+ * command for instance 2 which the controller does not answer.
  */
-static void add_expect_hci_list(struct test_data *data)
+static void test_pa_queued_params(const void *test_data)
 {
-	const struct generic_data *test = data->test_data;
-	const struct hci_cmd_data *hci_cmd_data;
+	struct test_data *data = tester_get_data();
 
-	/* Initialize the queue */
-	data->expect_hci_q = queue_new();
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+					pa_queue_hold_hook, NULL);
+
+	mgmt_send_nowait(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS,
+				data->mgmt_index, sizeof(pa_ext_adv_params_2),
+				pa_ext_adv_params_2, NULL, NULL, NULL);
+	mgmt_send_nowait(data->mgmt, MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				data->mgmt_index, sizeof(pa_params), pa_params,
+				NULL, NULL, NULL);
+	mgmt_send_nowait(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA,
+				data->mgmt_index, sizeof(pa_ext_adv_data),
+				pa_ext_adv_data, NULL, NULL, NULL);
+	mgmt_send_nowait(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS,
+				data->mgmt_index, sizeof(pa_ext_adv_params),
+				pa_ext_adv_params, pa_queued_params_callback,
+				NULL, NULL);
+	test_add_condition(data);
+}
 
-	hci_cmd_data = test->expect_hci_list;
-	for (; hci_cmd_data->opcode; hci_cmd_data++) {
-		struct hci_entry *entry;
+/* A second MGMT socket for commands which have to reach the kernel while it
+ * waits for the controller: a command written to it is handled before the
+ * write returns, where one sent through the mainloop is not.
+ */
+static struct io *pa_raw_io;
 
-		entry = new0(struct hci_entry, 1);
-		entry->cmd_data = hci_cmd_data;
-		queue_push_tail(data->expect_hci_q, entry);
+static bool pa_raw_send(uint16_t opcode, uint16_t index, const void *param,
+								uint16_t len)
+{
+	uint8_t buf[MGMT_HDR_SIZE + 32];
+	struct mgmt_hdr *hdr = (void *) buf;
 
-		test_add_condition(data);
-	}
+	if (!pa_raw_io || len > sizeof(buf) - MGMT_HDR_SIZE)
+		return false;
+
+	hdr->opcode = cpu_to_le16(opcode);
+	hdr->index = cpu_to_le16(index);
+	hdr->len = cpu_to_le16(len);
+	memcpy(buf + MGMT_HDR_SIZE, param, len);
+
+	return write(io_get_fd(pa_raw_io), buf, MGMT_HDR_SIZE + len) ==
+							MGMT_HDR_SIZE + len;
 }
 
-static void test_command_generic(const void *test_data)
+/* The answer to Set Advertising, then the command of the test */
+static bool pa_raw_read(struct io *io, void *user_data)
 {
 	struct test_data *data = tester_get_data();
-	const struct generic_data *test = data->test_data;
-	const void *send_param = test->send_param;
-	uint16_t send_len = test->send_len;
-	unsigned int id;
-	uint16_t index;
-
-	index = test->send_index_none ? MGMT_INDEX_NONE : data->mgmt_index;
+	uint8_t buf[512];
+	const struct mgmt_hdr *hdr = (void *) buf;
+	const struct mgmt_ev_cmd_status *ev = (void *) (buf + MGMT_HDR_SIZE);
+	uint16_t event;
+	ssize_t len;
 
-	if (test->expect_settings_set || test->expect_settings_unset ||
-					test->expect_settings_spontaneous) {
-		tester_print("Registering new settings notification");
+	len = read(io_get_fd(io), buf, sizeof(buf));
+	if (len < (ssize_t) (MGMT_HDR_SIZE + sizeof(*ev)))
+		return true;
 
-		id = mgmt_register(data->mgmt, MGMT_EV_NEW_SETTINGS, index,
-				command_generic_new_settings, NULL, NULL);
-		data->mgmt_settings_id = id;
+	event = le16_to_cpu(hdr->opcode);
+	if ((event != MGMT_EV_CMD_COMPLETE && event != MGMT_EV_CMD_STATUS) ||
+			le16_to_cpu(ev->opcode) != MGMT_OP_SET_ADVERTISING)
+		return true;
 
-		id = mgmt_register(data->mgmt_alt, MGMT_EV_NEW_SETTINGS, index,
-				command_generic_new_settings_alt, NULL, NULL);
-		data->mgmt_alt_settings_id = id;
-		test_add_condition(data);
+	tester_print("Set Advertising: %s (0x%02x)", mgmt_errstr(ev->status),
+								ev->status);
 
-		if (test->expect_settings_spontaneous)
-			test_add_condition(data);
+	if (ev->status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_BUSY);
+		tester_test_failed();
+	} else {
+		test_command_generic(data->test_data);
+		test_condition_complete(data);
 	}
 
-	if (test->expect_alt_ev) {
-		tester_print("Registering %s notification",
-					mgmt_evstr(test->expect_alt_ev));
-		id = mgmt_register(data->mgmt_alt, test->expect_alt_ev, index,
-					command_generic_event_alt, NULL, NULL);
-		data->mgmt_alt_ev_id = id;
-		test_add_condition(data);
+	pa_raw_io = NULL;
+	io_destroy(io);
+
+	return false;
+}
+
+static bool pa_raw_open(void)
+{
+	struct sockaddr_hci addr;
+	int fd;
+
+	fd = socket(PF_BLUETOOTH, SOCK_RAW | SOCK_CLOEXEC | SOCK_NONBLOCK,
+								BTPROTO_HCI);
+	if (fd < 0)
+		return false;
+
+	memset(&addr, 0, sizeof(addr));
+	addr.hci_family = AF_BLUETOOTH;
+	addr.hci_dev = HCI_DEV_NONE;
+	addr.hci_channel = HCI_CHANNEL_CONTROL;
+
+	if (bind(fd, (struct sockaddr *) &addr, sizeof(addr)) < 0) {
+		close(fd);
+		return false;
 	}
 
-	if (test->expect_hci_command) {
-		tester_print("Registering HCI command callback");
-		hciemu_add_central_post_command_hook(data->hciemu,
-						command_hci_callback, data);
-		test_add_condition(data);
-	} else if (test->expect_hci_list) {
-		/* Use this when it needs to check more than 1 hci command.
-		 * However, it cannot be used with expect_hci_command.
-		 */
-		tester_print("Registering HCI command list callback");
-		hciemu_add_central_post_command_hook(data->hciemu,
-					command_hci_list_callback, data);
-		add_expect_hci_list(data);
+	pa_raw_io = io_new(fd);
+	if (!pa_raw_io) {
+		close(fd);
+		return false;
 	}
 
-	if (test->send_opcode == 0x0000) {
-		tester_print("Executing no-op test");
-		return;
+	io_set_close_on_destroy(pa_raw_io, true);
+	io_set_read_handler(pa_raw_io, pa_raw_read, NULL, NULL);
+
+	return true;
+}
+
+/* The kernel waits for the answer to Write Local Name: the commands are
+ * queued behind Set Local Name, in this order.
+ */
+static bool pa_queued_adv_on_hook(const void *data, uint16_t len,
+							void *user_data)
+{
+	struct test_data *test = tester_get_data();
+
+	if (!pa_raw_send(MGMT_OP_ADD_PERIODIC_ADV_PARAMS, test->mgmt_index,
+					pa_params, sizeof(pa_params)) ||
+			!pa_raw_send(MGMT_OP_ADD_EXT_ADV_DATA,
+					test->mgmt_index, pa_ext_adv_data,
+					sizeof(pa_ext_adv_data)) ||
+			!pa_raw_send(MGMT_OP_SET_ADVERTISING, test->mgmt_index,
+					set_adv_on_param,
+					sizeof(set_adv_on_param))) {
+		tester_warn("Unable to queue the commands");
+		tester_test_failed();
 	}
 
-	tester_print("Sending %s (0x%04x)", mgmt_opstr(test->send_opcode),
-							test->send_opcode);
+	return true;
+}
 
-	if (test->send_func)
-		send_param = test->send_func(&send_len);
+/* Queue Set Advertising behind the commands which make instance 1 periodic
+ * and start its train, on a controller with a single advertising set: it is
+ * checked again when its turn has come.
+ */
+static void test_pa_queued_adv_on(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
 
-	if (test->force_power_off) {
-		mgmt_send_nowait(data->mgmt, test->send_opcode, index,
-					send_len, send_param,
-					command_generic_callback, NULL, NULL);
-		power_off(data->mgmt_index);
-	} else {
-		mgmt_send(data->mgmt, test->send_opcode, index, send_len,
-					send_param, command_generic_callback,
-					NULL, NULL);
+	if (!pa_raw_open()) {
+		tester_warn("Unable to open a second MGMT socket");
+		tester_test_failed();
+		return;
 	}
 
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_WRITE_LOCAL_NAME,
+					pa_queued_adv_on_hook, NULL);
+
+	mgmt_send_nowait(data->mgmt, MGMT_OP_SET_LOCAL_NAME, data->mgmt_index,
+				sizeof(set_adv_set_local_name_param),
+				set_adv_set_local_name_param, NULL, NULL, NULL);
 	test_add_condition(data);
 }
 
@@ -13927,6 +16193,166 @@ static const uint8_t resume_state_param_non_bt_wake[] = {
 	0x00
 };
 
+/* A suspended host is not asked for subevent data, and the train is back after
+ * the resume.
+ */
+static const struct generic_data pawr_suspend_resume = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train),
+	.expect_alt_ev = MGMT_EV_CONTROLLER_RESUME,
+	.expect_alt_ev_param = resume_state_param_non_bt_wake,
+	.expect_alt_ev_len = sizeof(resume_state_param_non_bt_wake),
+};
+
+static void pawr_resume(void *user_data)
+{
+	pa_force_suspend(tester_get_data(), false);
+}
+
+/* Suspend for some periodic advertising intervals, then resume: the controller
+ * has not asked for subevent data meanwhile, which would be an unexpected wake
+ * reason.
+ */
+static void test_pawr_suspend_resume(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	test_command_generic(test_data);
+
+	if (!pa_force_suspend(data, true))
+		return;
+
+	tester_wait(2, pawr_resume, NULL);
+}
+
+static void pawr_resume_request(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (!pa_force_suspend(data, false))
+		return;
+
+	test_pawr_answer(data->test_data);
+}
+
+/* The train asks for subevent data again once the host has resumed */
+static void test_pawr_resume_request(const void *test_data)
+{
+	if (!pa_force_suspend(tester_get_data(), true))
+		return;
+
+	tester_wait(1, pawr_resume_request, NULL);
+}
+
+static const uint8_t pa_add_advertising_2[] = {
+	0x02,			/* adv instance */
+	0x00, 0x00, 0x00, 0x00,	/* flags: none */
+	0x00, 0x00,		/* duration: default */
+	0x00, 0x00,		/* timeout: none */
+	0x00,			/* adv data len */
+	0x00,			/* scan rsp len */
+};
+
+static const struct setup_mgmt_cmd pa_setup_periodic_other[] = {
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params,
+		.send_len = sizeof(pa_ext_adv_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pa_params,
+		.send_len = sizeof(pa_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_ADVERTISING,
+		.send_param = pa_add_advertising_2,
+		.send_len = sizeof(pa_add_advertising_2),
+	},
+};
+
+/* A periodic instance which waits for its data is not done because another
+ * instance has been added: its parameters can still be set.
+ */
+static const struct generic_data pa_params_after_other = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pa_setup_periodic_other,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pa_setup_periodic_other),
+	.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+	.send_param = pawr_params,
+	.send_len = sizeof(pawr_params),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_param = pa_instance_1,
+	.expect_len = sizeof(pa_instance_1),
+};
+
+/* An instance whose advertising has timed out goes with the advertising sets
+ * as well when the controller is powered off.
+ */
+static const struct generic_data pawr_expired_power_off = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_train_timeout),
+	.send_opcode = MGMT_OP_SET_POWERED,
+	.send_param = set_powered_off_param,
+	.send_len = sizeof(set_powered_off_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_alt_ev = MGMT_EV_ADVERTISING_REMOVED,
+	.expect_alt_ev_param = pa_instance_1,
+	.expect_alt_ev_len = sizeof(pa_instance_1),
+};
+
+static const struct setup_mgmt_cmd pawr_setup_adv_train_timeout[] = {
+	{
+		.send_opcode = MGMT_OP_SET_ADVERTISING,
+		.send_param = set_adv_on_param,
+		.send_len = sizeof(set_adv_on_param),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_PARAMS,
+		.send_param = pa_ext_adv_params_timeout,
+		.send_len = sizeof(pa_ext_adv_params_timeout),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+		.send_param = pawr_params,
+		.send_len = sizeof(pawr_params),
+	},
+	{
+		.send_opcode = MGMT_OP_ADD_EXT_ADV_DATA,
+		.send_param = pa_ext_adv_data,
+		.send_len = sizeof(pa_ext_adv_data),
+	},
+};
+
+static int pa_global_params_check_func(const void *param, uint16_t length)
+{
+	const struct bt_hci_cmd_le_set_ext_adv_params *cp = param;
+
+	return length < sizeof(*cp) || cp->handle != 0x00;
+}
+
+/* The expired instance was the last one enabled. What refreshes the current
+ * instance has to go to global advertising then, as it does when the instance
+ * is removed.
+ */
+static const struct generic_data pawr_expired_global_connectable = {
+	.setup_settings = settings_powered_le,
+	.setup_mgmt_cmd_arr = pawr_setup_adv_train_timeout,
+	.setup_mgmt_cmd_arr_size = ARRAY_SIZE(pawr_setup_adv_train_timeout),
+	.send_opcode = MGMT_OP_SET_CONNECTABLE,
+	.send_param = set_connectable_on_param,
+	.send_len = sizeof(set_connectable_on_param),
+	.expect_status = MGMT_STATUS_SUCCESS,
+	.expect_ignore_param = true,
+	.expect_settings_set = MGMT_SETTING_CONNECTABLE,
+	.expect_hci_command = BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+	.expect_hci_len = sizeof(struct bt_hci_cmd_le_set_ext_adv_params),
+	.expect_hci_param_check_func = pa_global_params_check_func,
+};
+
 static const struct generic_data suspend_resume_success_1 = {
 	.setup_settings = settings_powered,
 	.expect_alt_ev = MGMT_EV_CONTROLLER_SUSPEND,
@@ -16279,6 +18705,329 @@ int main(int argc, char *argv[])
 				setup_add_ext_adv_on_off,
 				test_command_generic);
 
+	test_bredrle52("Add Periodic Adv Params - Success",
+				&pa_params_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Success (2nd instance)",
+				&pa_params_success_2,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Not powered",
+				&pa_params_not_powered,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - No instance",
+				&pa_params_no_instance,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Connectable",
+				&pa_params_connectable,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Legacy PDUs",
+				&pa_params_legacy,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Interval too short",
+				&pa_params_short_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Min above max interval",
+				&pa_params_min_above_max,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle50("Add Periodic Adv Params - Not supported (5.0)",
+				&pa_params_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - PAwR not supported (5.2)",
+				&pawr_params_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR Success",
+				&pawr_params_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR too many subevents",
+				&pawr_params_too_many_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Longer command",
+				&pa_params_long_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Longer command, not zero",
+				&pa_params_long_set_invalid,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52_full("Add Periodic Adv Params - Advertising paused",
+				&pa_params_advertising,
+				setup_command_generic, test_pa_paused_command,
+				10);
+
+	test_bredrle52_full("Add Ext Adv Params - Queued behind periodic",
+				&pa_queued_params,
+				setup_command_generic, test_pa_queued_params,
+				10);
+
+	test_bredrle52_full("Set Advertising - Off with pending periodic",
+				&pa_pending_adv_off,
+				setup_command_generic,
+				test_pa_pending_adv_toggle, 10);
+
+	test_bredrle52_full("Resume - Pending periodic instance",
+				&pa_pending_resume,
+				setup_command_generic, test_pa_pending_resume,
+				10);
+
+	test_bredrle60("Add Periodic Adv Params - Again before the data",
+				&pa_params_again,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Scannable",
+				&pa_params_scannable,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Instance advertising",
+				&pa_params_advertising,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Params - Train running",
+				&pa_params_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - PAwR values, no subevents",
+				&pa_params_pawr_values_no_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Subevent interval too short",
+				&pawr_params_short_subevent_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Subevents beyond interval",
+				&pawr_params_subevents_beyond_interval,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - No response slot delay",
+				&pawr_params_no_slot_delay,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Params - Slots beyond the subevent",
+				&pawr_params_slots_beyond_subevent,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic Success",
+				&pa_start_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic with scan response",
+				&pa_start_scan_rsp,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Data - Periodic after a refused one",
+				&pa_refused_start,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle52("Add Ext Adv Params - Periodic instance",
+				&pa_ext_adv_params_periodic,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Ext Adv Params - Periodic train running",
+				&pa_ext_adv_params_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Advertising - Periodic train running",
+				&pa_add_advertising_train_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle50("Add Periodic Adv Data - Not supported (5.0)",
+				&pa_data_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Success",
+				&pa_data_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Success (train running)",
+				&pa_data_success_running,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Not periodic",
+				&pa_data_not_periodic,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Invalid length",
+				&pa_data_invalid_len,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Add Periodic Adv Data - Invalid structure",
+				&pa_data_invalid_structure,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Add Periodic Adv Data - Instance with subevents",
+				&pa_data_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic Success",
+				&pa_remove_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic Success (All)",
+				&pa_remove_all_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Remove Advertising - PAwR Success",
+				&pawr_remove_success,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Remove Advertising - Periodic after a refused command",
+				&pa_refused_remove,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle60_full("Remove Advertising - PAwR after the timeout",
+				&pawr_timeout_remove,
+				setup_command_generic, test_pa_after_timeout,
+				5);
+
+	test_bredrle60_full("Add Ext Adv Data - PAwR after the timeout",
+				&pawr_timeout_restart,
+				setup_command_generic, test_pa_after_timeout,
+				5);
+
+	test_bredrle60_full("Set Advertising - Off with expired PAwR instance",
+				&pawr_expired_adv_off,
+				setup_command_generic,
+				test_pa_expired_adv_toggle, 10);
+
+	test_bredrle60_full("Set Connectable - On with expired PAwR instance",
+				&pawr_expired_connectable,
+				setup_command_generic,
+				test_pa_expired_command, 10);
+
+	test_bredrle60_full("Set Advertising - Off after failed PAwR restart",
+				&pawr_expired_adv_off,
+				setup_command_generic,
+				test_pa_expired_data_fails, 15);
+
+	test_bredrle60("Set Advertising - On with single-set PAwR train",
+				&pawr_1_set_adv_on,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set Advertising - On with single-set PAwR pending",
+				&pawr_1_set_pending_adv_on,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52_full("Set Advertising - On single-set queued periodic",
+				&pa_1_set_queued_adv_on,
+				setup_command_generic, test_pa_queued_adv_on,
+				10);
+
+	test_bredrle60_full("Resume - PAwR events masked",
+				&pawr_suspend_resume,
+				setup_command_generic,
+				test_pawr_suspend_resume, 10);
+
+	test_bredrle60_full("Resume - PAwR data request",
+				&pawr_data_request,
+				setup_command_generic,
+				test_pawr_resume_request, 10);
+
+	test_bredrle60("Set Powered - Off with PAwR train",
+				&pawr_power_off,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60_full("Set Powered - Off with expired PAwR instance",
+				&pawr_expired_power_off,
+				setup_command_generic,
+				test_pa_after_timeout, 10);
+
+	test_bredrle60_full("Set Connectable - On global with expired PAwR",
+				&pawr_expired_global_connectable,
+				setup_command_generic,
+				test_pa_after_timeout, 10);
+
+	test_bredrle60("Add Periodic Adv Params - After another instance",
+				&pa_params_after_other,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set Low Energy - Off with periodic train",
+				&pa_le_off,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set Powered - Off after a refused periodic start",
+				&pa_refused_power_off,
+				setup_command_generic, test_pa_refused_data);
+
+	test_bredrle60("Set PA Subevent Data - No subevents",
+				&pa_subevent_data_no_subevents,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle52("Set PA Subevent Data - Not supported (5.2)",
+				&pa_subevent_data_not_supported,
+				NULL, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Not powered",
+				&pa_subevent_data_not_powered,
+				NULL, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No entries",
+				&pa_subevent_data_no_entries,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Entry beyond the packet",
+				&pa_subevent_data_short_entry,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Octets after the entries",
+				&pa_subevent_data_trailing,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No such subevent",
+				&pa_subevent_data_no_such_subevent,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No such response slot",
+				&pa_subevent_data_no_such_slot,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Subevent twice",
+				&pa_subevent_data_subevent_twice,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - Too many entries",
+				&pa_subevent_data_too_many,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("Set PA Subevent Data - No request",
+				&pa_subevent_data_no_request,
+				setup_command_generic, test_command_generic);
+
+	test_bredrle60("PA Subevent Data Request - Success",
+				&pawr_data_request,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60("Set PA Subevent Data - Success",
+				&pawr_answer_success,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60("Set PA Subevent Data - Success (two commands)",
+				&pawr_answer_two,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60_full("Set PA Subevent Data - Sent twice",
+				&pawr_answer_twice,
+				setup_command_generic, test_pawr_answer, 5);
+
+	test_bredrle60("Set PA Subevent Data - Success after a refused one",
+				&pawr_answer_refused,
+				setup_command_generic, test_pawr_answer);
+
+	test_bredrle60_full("Set PA Subevent Data - Success after the timeout",
+				&pawr_timeout_answer,
+				setup_command_generic, test_pa_after_timeout,
+				5);
+
 
 	/* MGMT_OP_SET_DEVICE_ID
 	 * Using Bluetooth SIG for source.
-- 
2.47.3

